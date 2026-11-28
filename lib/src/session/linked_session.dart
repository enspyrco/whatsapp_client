// A linked device's connection after the link: log in with the saved
// credentials, keep the server stocked with pre-keys, mark the device
// active, and stay connected. Ported from whatsmeow 19d6135
// connectionevents.go (handleConnectSuccess), prekeys.go, notification.go
// and keepalive.go.
import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../connection/connection.dart';
import '../connection/info_queries.dart';
import '../pairing/device_credentials.dart';
import '../pairing/device_pairing.dart' show ConnectionOpener;
import '../pairing/linked_account.dart';
import '../pairing/pairing_stanzas.dart';
import '../registration/registration.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import '../signal/one_time_pre_keys.dart';
import '../signal/sender_key_files.dart';
import '../signal/sender_keys.dart';
import '../signal/signal_address.dart';
import '../signal/signal_decrypter.dart';
import '../signal/signal_session_files.dart';
import 'incoming_message.dart';
import 'message_plaintext.dart';
import 'message_receipts.dart';
import 'part_decryption.dart';
import 'pre_key_bundle_stanzas.dart';
import 'pre_key_stanzas.dart';
import 'received_message.dart';
import 'stanza_acknowledgements.dart';
import 'user_sync_stanzas.dart';

/// Something that happened on a linked session.
sealed class SessionEvent {
  const SessionEvent();
}

/// The server accepted the login.
final class LoggedIn extends SessionEvent {
  const LoggedIn();
}

/// The server refused the login. Reason 401 means the phone removed this
/// device.
final class LoginRefused extends SessionEvent {
  const LoginRefused(this.answer);

  final LoginRejected answer;
}

/// The server said how many pre-keys it holds; [heldHere] is how many this
/// device has uploaded and still holds the private halves of.
final class PreKeysCounted extends SessionEvent {
  const PreKeysCounted({required this.onServer, required this.heldHere});

  final int onServer;
  final int heldHere;
}

/// The server accepted [count] new pre-keys, ids [first] to [last].
final class PreKeysUploaded extends SessionEvent {
  const PreKeysUploaded(this.count, this.first, this.last);

  final int count;
  final PreKeyId first;
  final PreKeyId last;
}

/// The server accepted that this device is active.
final class MarkedActive extends SessionEvent {
  const MarkedActive();
}

/// Every part of the message [id] was handed over (or had been before) and
/// its receipt sent: the server may now delete it.
final class MessageReceipted extends SessionEvent {
  const MessageReceipted(
    this.id, {
    required this.kinds,
    required this.parts,
    required this.again,
    this.neverReadable = 0,
  });

  final String id;

  /// How each of its parts was encrypted, in order: a pre-key message
  /// started a Signal session, a plain message used one already kept.
  final List<EncryptionKind> kinds;

  /// How many parts were handed over this time.
  final int parts;

  /// How many parts had already been handed over: a redelivery after a
  /// crash, or the server sending it twice.
  final int again;

  /// How many group parts were sent before this device was given the
  /// sender's key: no retry can bring that key, so they are receipted
  /// unread.
  final int neverReadable;
}

/// The message [id] carried [group]'s sender key [keyId], now kept, so
/// group messages under it can be read.
final class SenderKeyKept extends SessionEvent {
  const SenderKeyKept(this.id, this.group, this.keyId);

  final String id;
  final SenderKeyName group;
  final int keyId;
}

/// The message [id] started a Signal session with the one-time pre-key
/// [preKey], which is now deleted here: the server gives each one out once.
final class OneTimePreKeyUsed extends SessionEvent {
  const OneTimePreKeyUsed(this.id, this.preKey);

  final String id;
  final PreKeyId preKey;
}

/// Why a message was left on the server unreceipted.
enum NotReadReason {
  /// The sender is not a device this session keeps Signal sessions with.
  noSignalAddress,

  /// A part would not decrypt.
  undecryptable,

  /// It has no part, or a part of a kind this device does not read.
  unknownPart,

  /// It decrypted, but its padding is wrong.
  badPadding,

  /// It decrypted to a plaintext version this device does not know.
  unknownVersion,
}

/// The message [id] was not read, so it stays on the server and comes
/// again at the next login. [detail] says why in words.
final class MessageNotRead extends SessionEvent {
  const MessageNotRead(this.id, this.reason, [this.detail = '']);

  final String id;
  final NotReadReason reason;
  final String detail;
}

/// The message [id] decrypted to something that is not a waE2E.Message,
/// and was refused with a negative ack: the server drops it.
final class MessageRefused extends SessionEvent {
  const MessageRefused(this.id, this.detail);

  final String id;
  final String detail;
}

/// A node this session does not handle yet, already acknowledged when it
/// was a notification.
final class NodeUnhandled extends SessionEvent {
  const NodeUnhandled(this.node);

  final Node node;
}

/// Something the session does for itself failed; the connection stays up.
final class SessionTrouble extends SessionEvent {
  const SessionTrouble(this.doing, this.error);

  /// What it was doing, in words.
  final String doing;
  final Exception error;
}

/// The connection ended; nothing more follows.
final class SessionEnded extends SessionEvent {
  const SessionEnded(this.end);

  final ConnectionEnd end;
}

/// Where a session's decrypted messages go, and where the Signal sessions
/// and group sender keys they were decrypted with are kept.
typedef MessageReceiver = ({
  SignalSessionStore sessions,
  SenderKeyStore senderKeys,
  Future<void> Function(ReceivedMessage message) deliver,
});

/// A linked device logged in with its saved credentials.
final class LinkedSession {
  LinkedSession._(
    this._credentials,
    this._save,
    this._receiver,
    this._sleep,
    this._random,
  );

  DeviceCredentials _credentials;
  final Future<void> Function(DeviceCredentials credentials) _save;
  final MessageReceiver? _receiver;
  final Future<void> Function(Duration duration) _sleep;
  final Random _random;
  late final PartDecrypter _decrypt;

  final StreamController<SessionEvent> _events = StreamController();
  late final WhatsAppConnection _connection;
  late final InfoQueries _queries;
  Future<void>? _uploading;
  bool _closed = false;

  /// Everything that happens, in order, ending with [SessionEnded].
  Stream<SessionEvent> get events => _events.stream;

  /// Logs in as [credentials]' account, which must be set, saving changed
  /// credentials (new pre-keys) with [save] before the server learns of
  /// them.
  ///
  /// With a [receiver], each decrypted message goes to its `deliver`, one
  /// at a time and in the order they arrive. Only once `deliver` completes
  /// is the session it was decrypted in saved to its `sessions`, its
  /// one-time pre-key dropped, and the receipt sent, which lets the server
  /// delete it. So a crash can hand the same message over twice, but never
  /// lose it. Without one, messages are left alone: reported as
  /// [NodeUnhandled], never receipted, and sent again at the next login.
  ///
  /// [open] connects to WhatsApp (the real server by default); [decrypt]
  /// decrypts a part (this device's Signal receiver by default); [sleep]
  /// waits between keep-alive pings (a timer by default).
  static Future<LinkedSession> start({
    required DeviceCredentials credentials,
    required Future<void> Function(DeviceCredentials credentials) save,
    MessageReceiver? receiver,
    ConnectionOpener? open,
    PartDecrypter? decrypt,
    Future<void> Function(Duration duration) sleep = _delay,
    Random? random,
  }) async {
    final account = credentials.account;
    if (account == null) {
      throw ArgumentError.value(credentials, 'credentials', 'not linked yet');
    }
    final opener =
        open ??
        (payload) => WhatsAppConnection.open(
          noiseKey: credentials.keys.noiseKey,
          payload: payload,
        );
    final source = random ?? Random.secure();
    final session = LinkedSession._(credentials, save, receiver, sleep, source);
    session._decrypt =
        decrypt ?? await signalPartDecrypter(() => session._credentials);
    final connection = await opener(loginPayload(account));
    session
      .._connection = connection
      .._queries = InfoQueries(connection.send, random: source);
    unawaited(session._read());
    return session;
  }

  /// The account this session is logged in as.
  LinkedAccount get account => _credentials.account!; // checked in start

  /// The credentials as last saved.
  DeviceCredentials get credentials => _credentials;

  /// Closes the connection; [events] ends with [SessionEnded].
  Future<void> close() async {
    _closed = true;
    await _connection.close();
  }

  /// Asks the server [lookup] about [users], phone numbers or LIDs with no
  /// device: whatsmeow's usync. Throws [InfoQueryError] when the server
  /// refuses or its reply has no user list.
  Future<List<UserSyncEntry>> lookUpUsers(
    UserSyncLookup lookup,
    List<UserAtServerJid> users,
  ) async {
    final reply = await _queries.request(
      InfoQueryNamespace.userSync,
      InfoQueryType.get,
      children: userSyncRequest(lookup, users, sessionId: _queries.nextId()),
    );
    return userSyncReplyOf(reply) ?? (throw InfoQueryError(reply));
  }

  /// Fetches [devices]' pre-key bundles: whatsmeow's fetchPreKeys. Each
  /// fetch uses up one of the device's one-time pre-keys on the server.
  /// Throws [InfoQueryError] when the server refuses or its reply has no
  /// list.
  Future<List<FetchedPreKeyBundle>> fetchPreKeyBundles(
    List<DeviceJid> devices,
  ) async {
    final reply = await _queries.request(
      InfoQueryNamespace.encrypt,
      InfoQueryType.get,
      children: preKeyBundleRequest(devices),
    );
    return await preKeyBundlesOf(reply) ?? (throw InfoQueryError(reply));
  }

  Future<void> _read() async {
    var loggedIn = false;
    await for (final node in _connection.nodes) {
      if (_queries.takeReply(node)) continue;
      if (!loggedIn) {
        switch (LoginAnswer.parse(node)) {
          case LoginAccepted():
            loggedIn = true;
            _emit(const LoggedIn());
            unawaited(_afterLogin());
            unawaited(_keepAlive());
            continue;
          case final LoginRejected rejected:
            _emit(LoginRefused(rejected));
            await _connection.close();
            continue;
          case null:
            break;
        }
      }
      if ((_receiver, IncomingMessage.parse(node)) case (
        final receiver?,
        final message?,
      )) {
        await _receive(receiver, message);
        continue;
      }
      if (ServerNotification.parse(node) case final notification?) {
        await _send(notification.acknowledgement());
        if (notification.preKeysLeft case final left?) {
          _emit(
            PreKeysCounted(
              onServer: left,
              heldHere: _credentials.oneTimePreKeys.uploadedCount,
            ),
          );
          if (left < preKeyRefillBelow) unawaited(_upload(first: false));
          continue;
        }
      }
      if (receiptAcknowledgement(node) case final ack?) await _send(ack);
      _emit(NodeUnhandled(node));
    }
    _closed = true;
    _queries.abandonAll();
    _emit(SessionEnded(await _connection.ended));
    await _events.close();
  }

  /// whatsmeow's decryptMessages, in SynchronousAck's order: each part is
  /// decrypted, handed over, and only then kept, so the receipts that end
  /// it go out after everything they promise is on disk. Anything that
  /// stops part way sends no receipt, and the server sends it all again.
  Future<void> _receive(
    MessageReceiver receiver,
    IncomingMessage message,
  ) async {
    final address = SignalAddress.of(message.sender);
    if (address == null) {
      _emit(
        MessageNotRead(
          message.id,
          NotReadReason.noSignalAddress,
          '${message.sender}',
        ),
      );
      return;
    }
    if (message.unknownParts > 0 || message.parts.isEmpty) {
      _emit(
        MessageNotRead(
          message.id,
          NotReadReason.unknownPart,
          '${message.unknownParts} of its parts are of a kind not read here',
        ),
      );
      return;
    }
    final fromUs = fromThisAccount(message, account);
    final group = SenderKeyName.of(message.from, address);
    var delivered = 0;
    var again = 0;
    var neverReadable = 0;
    var protocolFromPeer = false;
    String? refused;
    try {
      var session = await receiver.sessions.load(address);
      for (final (index, part) in message.parts.indexed) {
        final Uint8List decryptedBytes;
        final Future<void> Function() keep;
        try {
          if (part.kind == EncryptionKind.senderKeyMessage) {
            if (group == null) {
              _emit(
                MessageNotRead(
                  message.id,
                  NotReadReason.unknownPart,
                  'part $index is a sender-key message outside a group',
                ),
              );
              return;
            }
            final groupMessage =
                SenderKeyMessage.parse(part.ciphertext) ??
                (throw const SignalDecryptException(DecryptFailure.malformed));
            final record = await receiver.senderKeys.load(group);
            final decrypted = await record.decrypt(groupMessage);
            decryptedBytes = decrypted.plaintext;
            keep = () => receiver.senderKeys.save(group, decrypted.record);
          } else {
            final decrypted = await _decrypt(session, part);
            decryptedBytes = decrypted.plaintext;
            keep = () async {
              if (part.keepsSession) {
                await receiver.sessions.save(address, decrypted.session);
                session = decrypted.session;
              }
              if (decrypted.usedPreKey case final used?) {
                await _keep(
                  _credentials.withOneTimePreKeys(
                    _credentials.oneTimePreKeys.without(used),
                  ),
                );
                _emit(OneTimePreKeyUsed(message.id, used));
              }
            };
          }
        } on SignalDecryptException catch (error) {
          switch (error.failure) {
            case DecryptFailure.duplicate:
              again++;
              continue;
            case DecryptFailure.beforeSenderKey:
              // whatsmeow ignores ErrOldCounter: no retry can bring the key.
              neverReadable++;
              continue;
            case DecryptFailure.malformed ||
                DecryptFailure.unsupported ||
                DecryptFailure.noSession ||
                DecryptFailure.unknownSignedPreKey ||
                DecryptFailure.unknownOneTimePreKey ||
                DecryptFailure.tooFarAhead ||
                DecryptFailure.badMac ||
                DecryptFailure.badCiphertext ||
                // Left on the server until a retry receipt can ask for
                // the key again.
                DecryptFailure.noSenderKey ||
                DecryptFailure.badSignature:
              _emit(
                MessageNotRead(
                  message.id,
                  NotReadReason.undecryptable,
                  '$error',
                ),
              );
              return;
          }
        }
        final plaintext = unpadPlaintext(decryptedBytes, part.version);
        if (plaintext == null) {
          _emit(MessageNotRead(message.id, NotReadReason.badPadding));
          return;
        }
        if (part.version != 2 && part.version != 3) {
          _emit(
            MessageNotRead(
              message.id,
              NotReadReason.unknownVersion,
              'version ${part.version}',
            ),
          );
          return;
        }
        final content = part.version == 3
            ? ArmadilloContent(plaintext)
            : _e2eContent(plaintext);
        if (content == null) {
          refused = 'part $index is not a waE2E.Message';
        } else {
          if (content case E2EContent(:final message)) {
            protocolFromPeer |= message.hasProtocolMessage();
          }
          await receiver.deliver(
            ReceivedMessage(
              id: message.id,
              chat: message.recipient ?? message.from,
              sender: message.sender,
              fromThisAccount: fromUs,
              part: index,
              content: content,
            ),
          );
          delivered++;
        }
        await keep();
        // The sender key comes in a direct part of the same stanza as the
        // group parts it opens, so it is kept before the next part.
        if ((group, content) case (
          final group?,
          E2EContent(message: final carried),
        )) {
          await _keepSenderKey(receiver, message.id, group, carried);
        }
        if (refused != null) break;
      }
    } on Exception catch (error) {
      _emit(SessionTrouble('receiving message ${message.id}', error));
      return;
    }
    if (refused case final detail?) {
      await _send(negativeAck(message, NackReason.invalidProtobuf));
      _emit(MessageRefused(message.id, detail));
      return;
    }
    if (protocolFromPeer && message.fromPeer) {
      await _send(peerProtocolReceipt(message, account));
    }
    await _send(deliveryReceipt(message, account));
    _emit(
      MessageReceipted(
        message.id,
        kinds: [for (final part in message.parts) part.kind],
        parts: delivered,
        again: again,
        neverReadable: neverReadable,
      ),
    );
  }

  /// whatsmeow's processProtocolParts: a sender-key distribution in
  /// [carried], or in the message it wraps when sent from this account's
  /// own device, joins [group]'s record. One that will not parse is
  /// reported and skipped, as whatsmeow logs and skips it.
  Future<void> _keepSenderKey(
    MessageReceiver receiver,
    String id,
    SenderKeyName group,
    e2e.Message carried,
  ) async {
    final inner = carried.deviceSentMessage.hasMessage()
        ? carried.deviceSentMessage.message
        : carried;
    if (!inner.hasSenderKeyDistributionMessage()) return;
    final bytes =
        inner.senderKeyDistributionMessage.axolotlSenderKeyDistributionMessage;
    final distribution = SenderKeyDistribution.parse(bytes);
    if (distribution == null) {
      _emit(
        SessionTrouble(
          'reading the sender key in message $id',
          FormatException('not a sender-key distribution from $group'),
        ),
      );
      return;
    }
    final record = await receiver.senderKeys.load(group);
    await receiver.senderKeys.save(
      group,
      record.withDistribution(distribution),
    );
    _emit(SenderKeyKept(id, group, distribution.keyId));
  }

  /// whatsmeow's handleConnectSuccess: top up the pre-keys if either side
  /// is short of them, then mark the device active.
  Future<void> _afterLogin() async {
    await _trying('counting the pre-keys on the server', () async {
      final reply = await _queries.request(
        InfoQueryNamespace.encrypt,
        InfoQueryType.get,
        children: preKeyCountQuery(),
      );
      final onServer = preKeyCountOf(reply) ?? (throw InfoQueryError(reply));
      final heldHere = _credentials.oneTimePreKeys.uploadedCount;
      _emit(PreKeysCounted(onServer: onServer, heldHere: heldHere));
      if (onServer < preKeyRefillBelow || heldHere < preKeyRefillBelow) {
        await _upload(first: onServer == 0 && heldHere == 0);
      }
    });
    await _trying('marking the device active', () async {
      await _queries.request(
        InfoQueryNamespace.passive,
        InfoQueryType.set,
        children: markActive(),
      );
      _emit(const MarkedActive());
    });
  }

  /// One upload at a time: a second request while one runs waits for it
  /// and sends nothing, since the first leaves the server stocked.
  Future<void> _upload({required bool first}) {
    final running = _uploading;
    if (running != null) return running;
    final upload = _trying(
      'uploading pre-keys',
      () => _uploadBatch(first),
    ).whenComplete(() => _uploading = null);
    return _uploading = upload;
  }

  Future<void> _uploadBatch(bool first) async {
    final (held, batch) = await _credentials.oneTimePreKeys.nextUpload(
      first ? firstPreKeyBatchSize : preKeyBatchSize,
    );
    await _keep(_credentials.withOneTimePreKeys(held));
    await _queries.request(
      InfoQueryNamespace.encrypt,
      InfoQueryType.set,
      children: await preKeyUpload(_credentials.keys, batch),
    );
    await _keep(
      _credentials.withOneTimePreKeys(held.uploadedThrough(batch.last.id)),
    );
    _emit(PreKeysUploaded(batch.length, batch.first.id, batch.last.id));
  }

  Future<void> _keep(DeviceCredentials credentials) async {
    await _save(credentials);
    _credentials = credentials;
  }

  /// whatsmeow's keepAliveLoop: an empty `w:p` iq every 20 to 30 seconds.
  Future<void> _keepAlive() async {
    while (true) {
      await _sleep(Duration(milliseconds: 20000 + _random.nextInt(10000)));
      if (_closed) return;
      await _trying('pinging the server', () async {
        await _queries.request(InfoQueryNamespace.keepAlive, InfoQueryType.get);
      });
    }
  }

  /// Work started before the end can finish after it; its events are
  /// dropped, since [SessionEnded] is last.
  void _emit(SessionEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  Future<void> _send(Node node) async {
    try {
      await _connection.send(node);
    } on Exception catch (error) {
      _emit(SessionTrouble('sending ${node.tag}', error));
    }
  }

  Future<void> _trying(String doing, Future<void> Function() action) async {
    try {
      await action();
    } on InfoQueryUnanswered {
      // The connection ended; SessionEnded says so.
    } on Exception catch (error) {
      if (!_closed) _emit(SessionTrouble(doing, error));
    }
  }
}

Future<void> _delay(Duration duration) => Future<void>.delayed(duration);

E2EContent? _e2eContent(Uint8List plaintext) {
  try {
    return E2EContent(e2e.Message.fromBuffer(plaintext));
  } on InvalidProtocolBufferException {
    return null;
  }
}
