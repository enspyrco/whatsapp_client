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
import '../signal/key_agreement.dart';
import '../signal/one_time_pre_keys.dart';
import '../signal/sender_key_files.dart';
import '../signal/sender_keys.dart';
import '../signal/signal_address.dart';
import '../signal/signal_decrypter.dart';
import '../signal/signal_encrypter.dart';
import '../signal/signal_session.dart';
import '../signal/signal_session_files.dart';
import 'direct_message_stanzas.dart';
import 'incoming_message.dart';
import 'incoming_receipt.dart';
import 'message_ids.dart';
import 'message_plaintext.dart';
import 'message_receipts.dart';
import 'message_send_acks.dart';
import 'part_decryption.dart';
import 'pre_key_bundle_stanzas.dart';
import 'pre_key_stanzas.dart';
import 'received_message.dart';
import 'retry_receipt_records.dart';
import 'session_strand.dart';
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

/// The server accepted the pre-keys numbered [ids]. Ids wrap, so they
/// need not rise.
final class PreKeysUploaded extends SessionEvent {
  const PreKeysUploaded(this.ids);

  final List<PreKeyId> ids;

  int get count => ids.length;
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

/// A part of the message [id] would not decrypt, so a retry receipt went
/// to its sender, asking it to encrypt the message again. [tries] runs
/// from 1 to one below [retryReceiptLimit]; the try that reaches the limit
/// is [MessageAbandoned] instead. [withKeys] when the receipt carried a
/// pre-key for a new Signal session. The copy that failed was acked, so
/// the server drops it. [error] says why it failed.
final class RetryReceiptSent extends SessionEvent {
  const RetryReceiptSent(
    this.id,
    this.tries,
    this.error, {
    required this.withKeys,
  });

  final String id;
  final int tries;
  final SignalDecryptException error;
  final bool withKeys;
}

/// The one-time pre-keys [preKeys], given directly in retry receipts, were
/// held for [givenKeyLife] unused and are now deleted here.
final class GivenPreKeysRetired extends SessionEvent {
  const GivenPreKeysRetired(this.preKeys);

  final List<PreKeyId> preKeys;
}

/// The message [id] would not decrypt and was acked unread once its
/// retries were spent, so it is gone. Emitted once, when the ack goes out.
final class MessageAbandoned extends SessionEvent {
  const MessageAbandoned(this.id, this.reason);

  final String id;
  final RetriesSpent reason;
}

/// The server has sent everything it held while this device was offline:
/// [count] stanzas. whatsmeow's OfflineSyncCompleted.
final class OfflineQueueSent extends SessionEvent {
  const OfflineQueueSent(this.count);

  final int count;
}

/// Why a message was left on the server unreceipted.
enum NotReadReason {
  /// The sender is not a device this session keeps Signal sessions with.
  noSignalAddress,

  /// It has no part, or a part of a kind this device does not read.
  unknownPart,

  /// It decrypted, but its padding is wrong.
  badPadding,

  /// It decrypted to a plaintext version this device does not know.
  unknownVersion,

  /// It would not decrypt, and the retry record had no room to ask the
  /// sender for another copy.
  retryRecordFull,

  /// It would not decrypt, and its next try needs a one-time pre-key, but
  /// the sender or this device holds as many given keys as allowed. It is
  /// answered on this connection once one is used or ages out, unless too
  /// many copies are waiting, which [MessageNotRead.detail] says.
  givenKeyLimit,

  /// It would not decrypt, and its next try needs a one-time pre-key, but
  /// every pre-key id is held. Only a used or retired key frees one; it is
  /// waited for as [givenKeyLimit] is.
  preKeyIdsFull,
}

/// The message [id] was not read, so it stays on the server and comes
/// again at the next login, or, for [NotReadReason.givenKeyLimit] and
/// [NotReadReason.preKeyIdsFull], sooner if a key frees on this
/// connection. [detail] says why in words.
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

/// [device] showed an identity key other than the one its Signal session
/// held, and the new key is now trusted in its place: whatsmeow's
/// IdentityChange with AutoTrustIdentity. Usually the person reinstalled
/// WhatsApp; it is also what a key swapped in transit looks like, which
/// is why it is reported every time.
final class IdentityChanged extends SessionEvent {
  const IdentityChanged(this.device);

  final Jid device;
}

/// A receipt for one or more messages, already acknowledged: one of ours
/// delivered or read, or one of this account's own devices reporting.
final class ReceiptArrived extends SessionEvent {
  const ReceiptArrived(this.receipt);

  final IncomingReceipt receipt;
}

/// A node this session does not handle yet, already acknowledged when it
/// was a notification or a receipt.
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

/// The receiver's `deliver` threw for part [part] of message [id]. Nothing
/// of that part is kept and no receipt is sent, so the server delivers the
/// message again at the next login.
final class DeliverFailed extends SessionEvent {
  const DeliverFailed(this.id, this.part, this.error, this.stack);

  final String id;
  final int part;

  /// An [Exception] or an [Error]: whatever `deliver` threw.
  final Object error;
  final StackTrace stack;
}

/// Reading stopped on something thrown that nothing else catches: a bug,
/// here or in a store passed in. [SessionEnded] follows.
final class SessionFailed extends SessionEvent {
  const SessionFailed(this.error, this.stack);

  final Object error;
  final StackTrace stack;
}

/// The connection ended; nothing more follows.
final class SessionEnded extends SessionEvent {
  const SessionEnded(this.end);

  final ConnectionEnd end;
}

/// What the server said when it took a sent message.
typedef SentMessage = ({
  String id,

  /// When the server took it, when the ack said.
  DateTime? at,

  /// The devices it was encrypted to.
  List<DeviceJid> reached,

  /// The devices it could not be encrypted to, and why in words: no
  /// session and no usable pre-key bundle. whatsmeow skips them the same
  /// way and sends to the rest.
  List<({DeviceJid device, String why})> missed,

  /// False when the server's participant list hash differs from the one
  /// sent: it knows devices the lookup did not list.
  bool deviceListCurrent,
});

/// Why a message was not sent, or not confirmed.
enum SendFailure {
  /// No device could be encrypted to, so nothing went out.
  noDevices,

  /// The server's ack carried an error code.
  refused,

  /// No ack came within [infoQueryTimeout]. It may still have been sent.
  timedOut,

  /// The connection ended before the ack came. It may still have been
  /// sent.
  connectionEnded,
}

final class MessageNotSent implements Exception {
  const MessageNotSent(this.id, this.failure, [this.detail = '']);

  final String id;
  final SendFailure failure;
  final String detail;

  @override
  String toString() => 'message $id not sent (${failure.name}) $detail';
}

/// Where a session's decrypted messages go, and where the Signal sessions
/// and group sender keys they were decrypted with are kept.
///
/// A message is decrypted, delivered and its session saved while sends
/// wait, so the two never step the same session at once. So `deliver`
/// must not wait for a [LinkedSession.sendText]: that send would wait for
/// `deliver` to finish, and neither would.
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
    this._clock,
    this._encrypter,
    this._strand,
    this._lease,
    this._givenKeyLimits,
  );

  DeviceCredentials _credentials;
  final Future<void> Function(DeviceCredentials credentials) _save;
  final MessageReceiver? _receiver;
  final Future<void> Function(Duration duration) _sleep;
  final Random _random;
  final DateTime Function() _clock;
  final SignalEncrypter _encrypter;
  late final PartDecrypter _decrypt;

  final StreamController<SessionEvent> _events = StreamController();
  late final WhatsAppConnection _connection;
  late final InfoQueries _queries;
  Future<void>? _uploading;
  bool _closed = false;

  /// Whether the server has sent everything it held for this device, so a
  /// sender's answer with a directly given key can no longer be waiting.
  bool _offlineQueueEnded = false;

  /// Work that loads and saves Signal sessions and pre-keys, one piece at
  /// a time; the only way to the retry record.
  final SessionStrand _strand;

  /// This connection's hold on the retry record, ended with the session.
  final RetryRecordsLease _lease;

  /// How many keys given in retry receipts may be held.
  final GivenKeyLimits _givenKeyLimits;

  /// Copies that would not decrypt and whose next try needs a key that
  /// could not be given, oldest first, unanswered: the server still holds
  /// each. Answered again when a key is used or retired; gone with the
  /// connection, after which the server sends them again.
  final List<_DeferredCopy> _deferred = [];

  /// Whether a key was used or retired since [_deferred] was last tried.
  bool _keyFreed = false;

  /// Sent messages waiting for their ack, by id.
  final Map<String, Completer<MessageSendAck>> _awaitingAcks = {};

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
  /// waits between keep-alive pings (a timer by default); [clock] dates
  /// new message ids, keys given in retry receipts, and when the server
  /// was known to have a retry answer; [newKeyPair] makes the keys a new
  /// outgoing Signal session starts from (random by default).
  ///
  /// [retryRecords] remembers what each message that would not decrypt
  /// was answered with. Pass the same one to each login in a process, so
  /// a copy the server sends again at the next login gets the same answer;
  /// a fresh one by default. Throws [StateError], before connecting, while
  /// another session holds it.
  ///
  /// [givenKeyLimits] bounds the one-time pre-keys given in retry
  /// receipts and held at once.
  static Future<LinkedSession> start({
    required DeviceCredentials credentials,
    required Future<void> Function(DeviceCredentials credentials) save,
    MessageReceiver? receiver,
    ConnectionOpener? open,
    PartDecrypter? decrypt,
    Future<void> Function(Duration duration) sleep = _delay,
    Random? random,
    DateTime Function() clock = DateTime.now,
    Future<X25519KeyPair> Function()? newKeyPair,
    RetryReceiptRecords? retryRecords,
    GivenKeyLimits givenKeyLimits = defaultGivenKeyLimits,
  }) async {
    final account = credentials.account;
    if (account == null) {
      throw ArgumentError.value(credentials, 'credentials', 'not linked yet');
    }
    final records = retryRecords ?? RetryReceiptRecords();
    final lease = records.connected();
    try {
      final opener =
          open ??
          (payload) => WhatsAppConnection.open(
            noiseKey: credentials.keys.noiseKey,
            payload: payload,
          );
      final source = random ?? Random.secure();
      final session = LinkedSession._(
        credentials,
        save,
        receiver,
        sleep,
        source,
        clock,
        SignalEncrypter(
          identity: credentials.keys.identity,
          registrationId: credentials.keys.registrationId,
          newKeyPair: newKeyPair,
        ),
        SessionStrand(lease),
        lease,
        givenKeyLimits,
      );
      session._decrypt =
          decrypt ?? await signalPartDecrypter(() => session._credentials);
      final connection = await opener(loginPayload(account));
      session
        .._connection = connection
        .._queries = InfoQueries(connection.send, random: source);
      unawaited(session._read());
      return session;
    } on Object {
      lease.end();
      rethrow;
    }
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

  /// Sends [text] to [chat], a person's LID, and waits for the server to
  /// take it: whatsmeow's SendMessage through sendDM.
  ///
  /// It looks up the person's devices and this account's, starts a Signal
  /// session from a pre-key bundle with each device that has none, and
  /// saves every session it steps before the message goes out, so a crash
  /// never sends twice under one key. A bundle is fetched only for a
  /// device with no session, so it has no earlier key to differ from.
  ///
  /// Needs a receiver, whose sessions it shares. Throws [MessageNotSent],
  /// [InfoQueryError] when the device lookup is refused, or
  /// [ConnectionClosed] when the session ended before the message went
  /// out, in which case no session was stepped for it.
  Future<SentMessage> sendText(UserAtServerJid chat, String text) async {
    if (chat.server != JidServer.lid) {
      throw ArgumentError.value(chat, 'chat', 'is not a LID');
    }
    final sessions =
        _receiver?.sessions ??
        (throw StateError('sending needs a receiver, whose sessions it uses'));
    final account = this.account;
    final users = await lookUpUsers(UserSyncLookup.devices, [
      chat,
      UserAtServerJid(account.lid.user, JidServer.lid),
    ]);
    final devices = [for (final user in users) ...user.devices];
    final missed = <({DeviceJid device, String why})>[];
    final recipients = <(DirectMessageRecipient, SignalAddress)>[];
    for (final recipient in directMessageRecipients(devices, account)) {
      switch (SignalAddress.of(recipient.device)) {
        case final address?:
          recipients.add((recipient, address));
        case null:
          missed.add((device: recipient.device, why: 'no Signal address'));
      }
    }
    final bundles = await _bundlesFor([
      for (final (recipient, address) in recipients)
        if (await sessions.load(address) == null) recipient.device,
    ]);

    final id = newMessageId(
      now: _clock(),
      ownUser: account.phoneNumberJid.user,
      random: _random,
    );
    final plaintexts = directTextPlaintexts(text, chat);
    final acked = Completer<MessageSendAck>();
    final reached = <DeviceJid>[];
    await _strand.run((_) async {
      final parts = <DirectMessagePart>[];
      final stepped = <(SignalAddress, SessionRecord)>[];
      for (final (recipient, address) in recipients) {
        // Loaded again here: a message read since the lookup may have
        // started a session with this device.
        var session = await sessions.load(address);
        if (session == null) {
          switch (bundles[address]) {
            case PreKeyBundleFetched(:final bundle):
              session = await _encrypter.startSession(null, bundle);
            case PreKeyBundleRefused(:final problem, :final detail):
              missed.add((
                device: recipient.device,
                why: '${problem.name}: $detail',
              ));
              continue;
            case null:
              missed.add((device: recipient.device, why: 'no bundle came'));
              continue;
          }
        }
        final plaintext = recipient.ownDevice
            ? plaintexts.ours
            : plaintexts.theirs;
        final encrypted = await _encrypter.encrypt(
          session,
          padPlaintext(plaintext, _random),
        );
        stepped.add((address, encrypted.session));
        parts.add((
          device: recipient.device,
          ciphertext: encrypted.ciphertext,
          isPreKeyMessage: encrypted.isPreKeyMessage,
        ));
      }
      if (parts.isEmpty) throw MessageNotSent(id, SendFailure.noDevices);
      for (final (address, session) in stepped) {
        await sessions.save(address, session);
      }
      _awaitingAcks[id] = acked;
      await _connection.send(
        directTextMessageStanza(
          id: id,
          chat: chat,
          parts: parts,
          account: account,
        ),
      );
      reached.addAll([for (final part in parts) part.device]);
    });
    final MessageSendAck ack;
    try {
      ack = await acked.future.timeout(
        infoQueryTimeout,
        onTimeout: () => throw MessageNotSent(id, SendFailure.timedOut),
      );
    } finally {
      _awaitingAcks.remove(id);
    }
    if (ack.error case final code?) {
      throw MessageNotSent(id, SendFailure.refused, 'error $code');
    }
    final phash = ack.phash;
    return (
      id: id,
      at: ack.at,
      reached: reached,
      missed: missed,
      deviceListCurrent: phash == null || phash == participantListHash(devices),
    );
  }

  /// whatsmeow's fetchPreKeysNoError: [devices]' bundles by address, or
  /// none when the fetch itself is refused, which leaves those devices
  /// out rather than failing the send.
  Future<Map<SignalAddress, FetchedPreKeyBundle>> _bundlesFor(
    List<DeviceJid> devices,
  ) async {
    if (devices.isEmpty) return const {};
    try {
      return {
        for (final fetched in await fetchPreKeyBundles(devices))
          ?SignalAddress.of(fetched.device): fetched,
      };
    } on InfoQueryError catch (error) {
      _emit(SessionTrouble('fetching pre-key bundles', error));
      return const {};
    }
  }

  /// Hands [node] to the send waiting for it, and says whether it was one.
  bool _takeAck(Node node) {
    final ack = messageSendAckOf(node);
    if (ack == null) return false;
    final waiting = _awaitingAcks.remove(ack.id);
    if (waiting == null) return false;
    waiting.complete(ack);
    return true;
  }

  /// Ends the session whatever stops [_readNodes]: anything thrown out of
  /// it is reported as [SessionFailed], and the session still ends with
  /// [SessionEnded], instead of escaping a loop nobody awaits.
  Future<void> _read() async {
    try {
      await _readNodes();
    } on Object catch (error, stack) {
      _emit(SessionFailed(error, stack));
    } finally {
      await _connection.close();
      _closed = true;
      _queries.abandonAll();
      for (final MapEntry(key: id, value: waiting) in _awaitingAcks.entries) {
        waiting.completeError(MessageNotSent(id, SendFailure.connectionEnded));
      }
      _awaitingAcks.clear();
      // The strand takes no more work and finishes what it has, so once
      // the record is free and SessionEnded is out, nothing of this
      // session writes the stores again: a caller that logs in again after
      // it never has two strands on one Signal session store.
      await _strand.close();
      _lease.end();
      _emit(SessionEnded(await _connection.ended));
      await _events.close();
    }
  }

  Future<void> _readNodes() async {
    var loggedIn = false;
    await for (final node in _connection.nodes) {
      if (_queries.takeReply(node)) continue;
      if (_takeAck(node)) continue;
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
        await _strand.run((records) async {
          await _receive(receiver, records, message);
          await _answerDeferred(records);
        });
        continue;
      }
      if (_offlineQueueEnd(node) case final count?) {
        final now = _clock();
        await _strand.run((records) async => records.offlineQueueEnded(now));
        _emit(OfflineQueueSent(count));
        _offlineQueueEnded = true;
        await _retireGivenKeys(now);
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
      if (receiptAcknowledgement(node) case final ack?) {
        await _send(ack);
        if (IncomingReceipt.parse(node) case final receipt?) {
          _emit(ReceiptArrived(receipt));
          continue;
        }
      }
      _emit(NodeUnhandled(node));
    }
  }

  /// whatsmeow's decryptMessages, in SynchronousAck's order: each part is
  /// decrypted, handed over, and only then kept, so the receipts that end
  /// it go out after everything they promise is on disk. A part that won't
  /// decrypt gets a retry receipt and an ack instead, so the sender
  /// encrypts the message again, and parts handed over before it are
  /// handed over again with the new copy. Anything else that stops part
  /// way sends no receipt, and the server sends it all again.
  Future<void> _receive(
    MessageReceiver receiver,
    RetryRecordsLease records,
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
    final handedOverBefore = records.delivered(retryKeyOf(message));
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
                final before = session;
                await receiver.sessions.save(address, decrypted.session);
                session = decrypted.session;
                if (_identityChanged(before, decrypted.session)) {
                  _emit(IdentityChanged(message.sender));
                }
              }
              if (decrypted.usedPreKey case final used?) {
                await _keep(
                  _credentials.withOneTimePreKeys(
                    _credentials.oneTimePreKeys.without(used),
                  ),
                );
                _keyFreed = true;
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
                DecryptFailure.noSenderKey ||
                DecryptFailure.badSignature:
              // A group part whose sender key never came in a direct part
              // gets keys at once: whatsmeow's isUnavailable.
              final noKeyInThisStanza =
                  error.failure == DecryptFailure.noSenderKey &&
                  message.parts
                      .take(index)
                      .every((p) => p.kind == EncryptionKind.senderKeyMessage);
              await _answerUndecryptable(
                records,
                message,
                address,
                error,
                withKeys: noKeyInThisStanza,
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
          // Nothing of a refused part is kept, so its copy decrypts and is
          // refused the same way whenever the server sends it again: if
          // the negative ack is lost, the next copy is never mistaken for
          // one already read and receipted as delivered.
          refused = 'part $index is not a waE2E.Message';
          break;
        } else if (handedOverBefore) {
          // A sender's re-encryption of a message already handed over: its
          // session is kept, since the sender's ratchet moved, but the
          // content is not handed over a second time.
          again++;
        } else {
          if (content case E2EContent(:final message)) {
            protocolFromPeer |= message.hasProtocolMessage();
          }
          try {
            await receiver.deliver(
              ReceivedMessage(
                id: message.id,
                chat: message.chat,
                sender: message.sender,
                fromThisAccount: fromUs,
                part: index,
                content: content,
                sentAt: message.sentAt,
                chatInOtherForm: message.chatInOtherForm,
                senderInOtherForm: message.senderInOtherForm,
              ),
            );
          } on Object catch (error, stack) {
            // deliver is the caller's code, so even an Error from it is
            // reported rather than left to stop the read loop.
            _emit(DeliverFailed(message.id, index, error, stack));
            return;
          }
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
      }
    } on Exception catch (error) {
      _emit(SessionTrouble('receiving message ${message.id}', error));
      return;
    }
    if (refused case final detail?) {
      await _end(
        records,
        message,
        const Refused(),
        negativeAck(message, NackReason.invalidProtobuf),
      );
      _emit(MessageRefused(message.id, detail));
      return;
    }
    if (protocolFromPeer && message.fromPeer) {
      await _send(peerProtocolReceipt(message, account));
    }
    await _end(
      records,
      message,
      const Delivered(),
      deliveryReceipt(message, account),
    );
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

  /// Answers a copy of [message] that won't decrypt, as the retry record
  /// says (docs/retry-try-design.md). A try is decided once, when its
  /// copy first arrives, and its receipt is built and recorded before
  /// anything is sent; every later send of it is the same bytes. A new
  /// try from the second on, or at once [withKeys], carries a fresh
  /// one-time pre-key, saved before it goes out. A key given is kept even
  /// when its receipt fails to send, since the bytes may still have
  /// reached the sender. A failed send leaves the record as it was: the
  /// connection is gone, and the copy comes back at the next login. A try
  /// that needs a key when none can be given is not asked for: the copy
  /// is deferred, unacked, until one frees.
  Future<void> _answerUndecryptable(
    RetryRecordsLease records,
    IncomingMessage message,
    SignalAddress sender,
    SignalDecryptException error, {
    required bool withKeys,
  }) async {
    final key = retryKeyOf(message);
    final copy = CopyHash.of(message);
    final ack = acknowledgementOf(message.node);
    switch (records.answer(key, copy, message.retryCount)) {
      case AckOnly():
        await _send(ack);
      case SendIssuanceAgain(:final issuance):
        if (await _handOff(records, issuance.receipt, issuance.receipt.node)) {
          await _handOff(records, issuance.receipt, ack);
        }
      case SendEndingAgain(:final finished):
        final first = finished.stanza.handedOff == null;
        final sent = await _handOff(
          records,
          finished.stanza,
          finished.stanza.node,
        );
        if (sent && first) {
          if (finished.ending case Abandoned(:final reason)) {
            _emit(MessageAbandoned(message.id, reason));
          }
        }
      case NewAttempt(:final attempt):
        Node? keys;
        if (attempt > 1 || withKeys) {
          switch (await _credentials.oneTimePreKeys.giveTo(
            sender,
            _clock(),
            limits: _givenKeyLimits,
          )) {
            case KeyGiven(:final held, :final key):
              await _keep(_credentials.withOneTimePreKeys(held));
              keys = await retryReceiptKeys(_credentials.keys, key, account);
            case KeyNotGiven(:final refusal):
              _defer(records, (
                message: message,
                sender: sender,
                error: error,
                withKeys: withKeys,
                copy: copy,
              ), refusal);
              return;
          }
        }
        final issuance = records.ask(
          key,
          attempt,
          copy,
          retryReceipt(
            message,
            account,
            count: attempt,
            registrationId: _credentials.keys.registrationId,
            keys: keys,
          ),
        );
        if (!await _handOff(records, issuance.receipt, issuance.receipt.node)) {
          return;
        }
        _emit(
          RetryReceiptSent(message.id, attempt, error, withKeys: keys != null),
        );
        await _handOff(records, issuance.receipt, ack);
      case GiveUp(:final retries):
        final reason = RetriesSpent(retries, error);
        final finished = records.finish(key, Abandoned(reason), ack);
        if (await _handOff(records, finished.stanza, ack)) {
          _emit(MessageAbandoned(message.id, reason));
        }
      case LeaveOnServer():
        _emit(
          MessageNotRead(
            message.id,
            NotReadReason.retryRecordFull,
            '${error.failure.name} with the retry record full',
          ),
        );
    }
  }

  /// Leaves [deferred] unanswered and remembers it to answer when a key
  /// frees: once, at most [GivenKeyLimits.perSender] per sender, and at
  /// most the record's capacity in all, so one sender can't crowd out the
  /// rest. A copy not remembered waits on the server for the next login,
  /// and its event says so.
  void _defer(
    RetryRecordsLease records,
    _DeferredCopy deferred,
    GivenKeyRefusal refusal,
  ) {
    final key = retryKeyOf(deferred.message);
    final known = _deferred.any(
      (other) =>
          other.copy == deferred.copy && retryKeyOf(other.message) == key,
    );
    final fromSender = _deferred
        .where((other) => other.sender == deferred.sender)
        .length;
    final remembered =
        known ||
        (fromSender < _givenKeyLimits.perSender &&
            _deferred.length < records.capacity);
    if (remembered && !known) _deferred.add(deferred);
    final why = switch (refusal) {
      GivenKeyRefusal.senderLimit =>
        '${deferred.sender} holds ${_givenKeyLimits.perSender} given keys',
      GivenKeyRefusal.deviceLimit =>
        'this device holds ${_givenKeyLimits.overall} given keys',
      GivenKeyRefusal.idsFull => 'every pre-key id is held',
    };
    _emit(
      MessageNotRead(deferred.message.id, switch (refusal) {
        GivenKeyRefusal.senderLimit ||
        GivenKeyRefusal.deviceLimit => NotReadReason.givenKeyLimit,
        GivenKeyRefusal.idsFull => NotReadReason.preKeyIdsFull,
      }, remembered ? why : '$why; too many waiting, so not until next login'),
    );
  }

  /// Answers the deferred copies again, oldest first, when a key has been
  /// used or retired since they were last tried. A copy whose sender still
  /// can't be given a key stays deferred without a new event; so does one
  /// whose answer fails, to be tried at the next freed key. Whatever
  /// happens, no copy leaves the list except by being answered.
  Future<void> _answerDeferred(RetryRecordsLease records) async {
    if (!_keyFreed) return;
    _keyFreed = false;
    final waiting = [..._deferred];
    _deferred.clear();
    var next = 0;
    try {
      for (; next < waiting.length; next++) {
        final deferred = waiting[next];
        if (_credentials.oneTimePreKeys.refusalFor(
              deferred.sender,
              limits: _givenKeyLimits,
            ) !=
            null) {
          _deferred.add(deferred);
          continue;
        }
        try {
          await _answerUndecryptable(
            records,
            deferred.message,
            deferred.sender,
            deferred.error,
            withKeys: deferred.withKeys,
          );
        } on Exception catch (error) {
          _deferred.add(deferred);
          _emit(
            SessionTrouble('answering message ${deferred.message.id}', error),
          );
        }
      }
    } finally {
      // An Error stops the loop; the copy it stopped at and those after
      // it stay, after the ones already put back.
      _deferred.addAll(waiting.skip(next));
    }
  }

  /// Ends [message] as [ending] with [node]. A message the record holds
  /// keeps [node], recorded before it is sent, so a copy that comes back
  /// gets the same answer; a message that never failed gets no entry. What
  /// goes out is the ending the record kept, which for a message already
  /// delivered is its first receipt. Ending a message also ends any copy
  /// of it deferred for want of a key: it must never be answered again.
  Future<void> _end(
    RetryRecordsLease records,
    IncomingMessage message,
    Ending ending,
    Node node,
  ) async {
    final key = retryKeyOf(message);
    _deferred.removeWhere((deferred) => retryKeyOf(deferred.message) == key);
    if (!records.tracks(key)) {
      await _send(node);
      return;
    }
    final kept = records.finish(key, ending, node).stanza;
    await _handOff(records, kept, kept.node);
  }

  /// Sends [node] for [kept] (its own stanza, or the ack after it), and
  /// notes the frame it went as. Says whether it went.
  Future<bool> _handOff(
    RetryRecordsLease records,
    KeptStanza kept,
    Node node,
  ) async {
    final frame = await _send(node);
    if (frame == null) return false;
    records.handedOff(kept, frame);
    return true;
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

  /// Each change to the pre-keys runs on the Signal session strand and
  /// starts from the credentials as they are then, so a key given out or
  /// spent while the upload waits on the server is never written over.
  /// With every pre-key id held, nothing is sent and the trouble is
  /// reported; the login goes on.
  Future<void> _uploadBatch(bool first) async {
    final batch = await _strand.run((_) async {
      final next = await _credentials.oneTimePreKeys.nextUpload(
        first ? firstPreKeyBatchSize : preKeyBatchSize,
      );
      if (next == null) return null;
      final (held, batch) = next;
      await _keep(_credentials.withOneTimePreKeys(held));
      return batch;
    });
    if (batch == null) {
      _emit(const SessionTrouble('uploading pre-keys', PreKeyIdsFull()));
      return;
    }
    await _queries.request(
      InfoQueryNamespace.encrypt,
      InfoQueryType.set,
      children: await preKeyUpload(_credentials.keys, batch),
    );
    final ids = [for (final key in batch) key.id];
    await _strand.run(
      (_) => _keep(
        _credentials.withOneTimePreKeys(
          _credentials.oneTimePreKeys.uploaded(ids),
        ),
      ),
    );
    _emit(PreKeysUploaded(ids));
  }

  /// Deletes the directly given keys held for [givenKeyLife] at [now], and
  /// answers any copy deferred for want of one.
  Future<void> _retireGivenKeys(DateTime now) => _strand.run((records) async {
    final (held, retired) = _credentials.oneTimePreKeys.retireGiven(now);
    if (retired.isEmpty) return;
    await _keep(_credentials.withOneTimePreKeys(held));
    _keyFreed = true;
    _emit(GivenPreKeysRetired(retired));
    await _answerDeferred(records);
  });

  Future<void> _keep(DeviceCredentials credentials) async {
    await _save(credentials);
    _credentials = credentials;
  }

  /// whatsmeow's keepAliveLoop: an empty `w:p` iq every 20 to 30 seconds.
  /// Its answer means the server has read every frame written before it,
  /// which confirms the retry answers in them.
  Future<void> _keepAlive() async {
    while (true) {
      await _sleep(Duration(milliseconds: 20000 + _random.nextInt(10000)));
      if (_closed) return;
      await _trying('pinging the server', () async {
        final (:frame, reply: _) = await _queries.requestNumbered(
          InfoQueryNamespace.keepAlive,
          InfoQueryType.get,
        );
        final now = _clock();
        await _strand.run((records) async => records.pingAnswered(frame, now));
        if (_offlineQueueEnded) await _retireGivenKeys(now);
      });
    }
  }

  /// Work started before the end can finish after it; its events are
  /// dropped, since [SessionEnded] is last.
  void _emit(SessionEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  /// Sends [node] and gives back its frame number, or null when the
  /// connection is gone; a failure is reported as [SessionTrouble].
  Future<int?> _send(Node node) async {
    try {
      return await _connection.send(node);
    } on Exception catch (error) {
      _emit(SessionTrouble('sending ${node.tag}', error));
      return null;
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

/// Every pre-key id is held, so no key can be made for upload.
final class PreKeyIdsFull implements Exception {
  const PreKeyIdsFull();

  @override
  String toString() => 'no pre-key id free';
}

/// A copy left unanswered until a key can be given for its next try, with
/// what answering it needs.
typedef _DeferredCopy = ({
  IncomingMessage message,
  SignalAddress sender,
  SignalDecryptException error,
  bool withKeys,
  CopyHash copy,
});

/// The count in `<ib><offline count=N/></ib>`, the server's mark that its
/// offline queue is done (whatsmeow connectionevents.go handleIB), or null
/// when [node] is not that.
int? _offlineQueueEnd(Node node) {
  // wire-ok: the stanza tag, read where the node arrives
  if (node.tag != 'ib') return null;
  // wire-ok: the child tag, read where the node arrives
  final offline = node.child('offline');
  if (offline == null) return null;
  return switch (offline.attributes['count']) {
    TextValue(:final text) => int.tryParse(text) ?? 0,
    JidValue() || null => 0,
  };
}

/// Whether [after] trusts another identity key than [before] did. The key a
/// session holds is the only record of a device's identity kept here, as
/// whatsmeow's identity table, which it fills and checks the same way.
bool _identityChanged(SessionRecord? before, SessionRecord after) {
  if (before == null) return false;
  final was = before.current.remoteIdentity;
  final now = after.current.remoteIdentity;
  if (was.length != now.length) return true;
  for (var i = 0; i < was.length; i++) {
    if (was[i] != now[i]) return true;
  }
  return false;
}

E2EContent? _e2eContent(Uint8List plaintext) {
  try {
    return E2EContent(e2e.Message.fromBuffer(plaintext));
  } on InvalidProtocolBufferException {
    return null;
  }
}
