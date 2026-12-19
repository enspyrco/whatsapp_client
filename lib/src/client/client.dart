// A linked device's connection after the link: log in with the saved
// credentials, keep the server stocked with pre-keys, mark the device
// active, and stay connected. Ported from whatsmeow 19d6135
// connectionevents.go (handleConnectSuccess), prekeys.go, notification.go
// and keepalive.go.
import 'message_ids.dart';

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
import '../pairing/account.dart';
import '../pairing/pairing_stanzas.dart';
import '../registration/registration.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import '../signal/key_agreement.dart';
import '../signal/one_time_pre_keys.dart';
import '../signal/own_sender_key.dart';
import '../signal/own_sender_key_files.dart';
import '../signal/sender_key_files.dart';
import '../signal/sender_keys.dart';
import '../signal/signal_address.dart';
import '../signal/signal_decrypter.dart';
import '../signal/signal_encrypter.dart';
import '../signal/signal_session.dart';
import '../signal/signal_session_files.dart';
import 'direct_message_stanzas.dart';
import 'group_member_stanzas.dart';
import 'group_message_stanzas.dart';
import 'incoming_message.dart';
import 'incoming_receipt.dart';
import 'incoming_retry_receipt.dart';
import 'message_plaintext.dart';
import 'message_receipts.dart';
import 'message_send_acks.dart';
import 'part_decryption.dart';
import 'phone_resend_answers.dart';
import 'phone_resend_requests.dart';
import 'pre_key_bundle_stanzas.dart';
import 'pre_key_stanzas.dart';
import 'received_message.dart';
import 'recently_sent.dart';
import 'session_strand.dart';
import 'stanza_acknowledgements.dart';
import 'user_sync_stanzas.dart';

/// Something that happened to a [Client].
sealed class ClientEvent {
  const ClientEvent();
}

/// The server accepted the login.
final class LoggedIn extends ClientEvent {
  const LoggedIn();
}

/// The server refused the login. Reason 401 means the phone removed this
/// device.
final class LoginRefused extends ClientEvent {
  const LoginRefused(this.answer);

  final LoginRejected answer;
}

/// The server said how many pre-keys it holds; [heldHere] is how many this
/// device has uploaded and still holds the private halves of.
final class PreKeysCounted extends ClientEvent {
  const PreKeysCounted({required this.onServer, required this.heldHere});

  final int onServer;
  final int heldHere;
}

/// The server accepted the pre-keys numbered [ids], never none. Ids wrap,
/// so they need not rise.
final class PreKeysUploaded extends ClientEvent {
  PreKeysUploaded(Iterable<PreKeyId> ids) : ids = List.unmodifiable(ids);

  final List<PreKeyId> ids;

  int get count => ids.length;
}

/// The server accepted that this device is active.
final class MarkedActive extends ClientEvent {
  const MarkedActive();
}

/// Every part of the message [id] was handed over (or had been before) and
/// its receipt sent: the server may now delete it.
final class MessageReceipted extends ClientEvent {
  const MessageReceipted(
    this.id, {
    required this.kinds,
    required this.parts,
    required this.again,
    this.neverReadable = 0,
  });

  final MessageId id;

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
final class SenderKeyKept extends ClientEvent {
  const SenderKeyKept(this.id, this.group, this.keyId);

  final MessageId id;
  final SenderKeyName group;
  final int keyId;
}

/// The message [id] started a Signal session with the one-time pre-key
/// [preKey], which is now deleted here: the server gives each one out once.
final class OneTimePreKeyUsed extends ClientEvent {
  const OneTimePreKeyUsed(this.id, this.preKey);

  final MessageId id;
  final PreKeyId preKey;
}

/// A part of the message [id] would not decrypt, so a retry receipt went
/// to its sender, asking it to encrypt the message again. [tries] runs
/// from 1 to one below [retryReceiptLimit]; the try that reaches the limit
/// is [MessageAbandoned] instead. [withKeys] when the receipt carried a
/// pre-key for a new Signal session. The copy that failed is acked after
/// it, so the server drops it. [error] says why it failed.
final class RetryReceiptSent extends ClientEvent {
  const RetryReceiptSent(
    this.id,
    this.tries,
    this.error, {
    required this.withKeys,
  });

  final MessageId id;
  final int tries;
  final SignalDecryptException error;
  final bool withKeys;
}

/// The one-time pre-keys [preKeys], given directly in retry receipts, were
/// held for [givenKeyLife] unused and are now deleted here.
final class GivenPreKeysRetired extends ClientEvent {
  const GivenPreKeysRetired(this.preKeys);

  final List<PreKeyId> preKeys;
}

/// A copy of the message [id] would not decrypt after [retries] retry
/// receipts, so no more are sent: it is acked unread and the server drops
/// it. Each copy past the limit is reported. [error] says why this copy
/// failed.
final class MessageAbandoned extends ClientEvent {
  const MessageAbandoned(this.id, this.retries, this.error);

  final MessageId id;
  final int retries;
  final SignalDecryptException error;
}

/// The sender's device sent this device no copy of the message [id], for
/// the reason [kind], so it was acked with nothing to read: whatsmeow's
/// UndecryptableMessage with IsUnavailable.
final class MessageUnavailable extends ClientEvent {
  const MessageUnavailable(this.id, this.kind);

  final MessageId id;
  final UnavailableKind kind;
}

/// The account's phone was asked, in the peer message [request], to send
/// the message [id] that this device could not read: whatsmeow's
/// immediateRequestMessageFromPhone. Its answer is handed over as a
/// [ReceivedMessage] whose `phoneRequest` is [request].
final class PhoneAskedToResend extends ClientEvent {
  const PhoneAskedToResend(this.id, this.request);

  final MessageId id;
  final MessageId request;
}

/// The server has sent everything it held while this device was offline:
/// [count] stanzas. whatsmeow's OfflineSyncCompleted.
final class OfflineQueueSent extends ClientEvent {
  const OfflineQueueSent(this.count);

  final int count;
}

/// Why a message was left on the server unreceipted.
enum NotReadReason {
  /// The sender is not a device this client keeps Signal sessions with.
  noSignalAddress,

  /// It has no part, or a part of a kind this device does not read.
  unknownPart,

  /// It decrypted, but its padding is wrong.
  badPadding,

  /// It decrypted to a plaintext version this device does not know.
  unknownVersion,
}

/// The message [id] was not read, so it stays on the server and comes
/// again at the next login. [detail] says why in words.
final class MessageNotRead extends ClientEvent {
  const MessageNotRead(this.id, this.reason, [this.detail = '']);

  final MessageId id;
  final NotReadReason reason;
  final String detail;
}

/// The message [id] decrypted to something that is not a waE2E.Message,
/// and was refused with a negative ack: the server drops it.
final class MessageRefused extends ClientEvent {
  const MessageRefused(this.id, this.detail);

  final MessageId id;
  final String detail;
}

/// [device] showed an identity key other than the one its Signal session
/// held, and the new key is now trusted in its place: whatsmeow's
/// IdentityChange with AutoTrustIdentity. Usually the person reinstalled
/// WhatsApp; it is also what a key swapped in transit looks like, which
/// is why it is reported every time.
final class IdentityChanged extends ClientEvent {
  const IdentityChanged(this.device);

  final Jid device;
}

/// A receipt for one or more messages, already acknowledged: one of ours
/// delivered or read, or one of this account's own devices reporting.
final class ReceiptArrived extends ClientEvent {
  const ReceiptArrived(this.receipt);

  final IncomingReceipt receipt;
}

/// [device] could not read the message [id] sent by this client, and has
/// been sent it again, encrypted to it alone. [tries] is the try its
/// request named; [newSession] when a new Signal session was started for
/// it.
final class MessageResent extends ClientEvent {
  const MessageResent(
    this.id,
    this.device, {
    required this.tries,
    required this.newSession,
  });

  final MessageId id;
  final DeviceJid device;
  final int tries;
  final bool newSession;
}

/// A node this client does not handle yet, already acknowledged when it
/// was a notification, a receipt or a call.
final class NodeUnhandled extends ClientEvent {
  const NodeUnhandled(this.node);

  final Node node;
}

/// Something the client does for itself failed; the connection stays up.
final class ClientTrouble extends ClientEvent {
  const ClientTrouble(this.doing, this.error);

  /// What it was doing, in words.
  final String doing;
  final Exception error;
}

/// The receiver's `deliver` threw for part [part] of message [id]. Nothing
/// of that part is kept and no receipt is sent, so the server delivers the
/// message again at the next login.
final class DeliverFailed extends ClientEvent {
  const DeliverFailed(this.id, this.part, this.error, this.stack);

  final MessageId id;
  final int part;

  /// An [Exception] or an [Error]: whatever `deliver` threw.
  final Object error;
  final StackTrace stack;
}

/// Reading stopped on something thrown that nothing else catches: a bug,
/// here or in a store passed in. [ClientEnded] follows.
final class ClientFailed extends ClientEvent {
  const ClientFailed(this.error, this.stack);

  final Object error;
  final StackTrace stack;
}

/// The connection ended and the client is connecting again. Another
/// [LoggedIn] follows once it has.
final class ConnectionLost extends ClientEvent {
  const ConnectionLost(this.end);

  final ConnectionEnd end;
}

/// An attempt to connect again failed; the client waits longer and tries
/// again.
final class ReconnectFailed extends ClientEvent {
  const ReconnectFailed(this.error);

  final Exception error;
}

/// The client ended, with how its last connection did; nothing more
/// follows.
final class ClientEnded extends ClientEvent {
  const ClientEnded(this.end);

  final ConnectionEnd end;
}

/// A device a message could not be encrypted to, and why in words: no
/// session and no usable pre-key bundle. whatsmeow skips them the same way
/// and sends to the rest.
typedef MissedDevice = ({DeviceJid device, String why});

/// What the server said when it took a sent message.
typedef SentMessage = ({
  MessageId id,

  /// When the server took it, when the ack said.
  DateTime? at,

  /// The devices it was encrypted to.
  List<DeviceJid> reached,

  List<MissedDevice> missed,

  /// False when the server's participant list hash differs from the one
  /// sent: it knows devices the lookup did not list.
  bool deviceListCurrent,
});

/// Why a message was not sent, or not confirmed.
enum SendFailure {
  /// No device could be encrypted to, so nothing went out.
  noDevices,

  /// The group addresses its members by phone number, which this client
  /// does not send to yet, so nothing went out.
  addressedByPhoneNumber,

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

  final MessageId id;
  final SendFailure failure;
  final String detail;

  @override
  String toString() => 'message $id not sent (${failure.name}) $detail';
}

/// Why a device that asked for a message again was not sent it.
final class MessageNotResent implements Exception {
  const MessageNotResent(this.id, this.device, this.detail);

  final MessageId id;
  final DeviceJid device;
  final String detail;

  @override
  String toString() => 'message $id not sent again to $device: $detail';
}

/// How much longer each attempt to reconnect waits than the one before, the
/// first not waiting at all: whatsmeow's autoReconnectDelay.
const Duration reconnectDelayStep = Duration(seconds: 2);

/// How long a connection has to last after its login for the wait before
/// reconnecting to start again from nothing. whatsmeow starts it again at
/// the login itself, so there a login that is accepted and then dropped
/// every time repeats with no wait at all.
const Duration steadyConnectionAge = Duration(minutes: 1);

/// How long the server has to answer a keep-alive ping: whatsmeow's
/// KeepAliveResponseDeadline.
const Duration pingAnswerDeadline = Duration(seconds: 10);

/// How long pings can go unanswered before the client connects again:
/// whatsmeow's KeepAliveMaxFailTime.
const Duration longestWithoutPingAnswer = Duration(minutes: 3);

/// How long after starting a new Signal session with a device, for a retry
/// receipt without keys, another may be started: whatsmeow's
/// recreateSessionTimeout.
const Duration sessionRestartInterval = Duration(hours: 1);

/// Where a client's decrypted messages go, and where its Signal sessions,
/// the group sender keys it was given, and its own sender keys are kept.
///
/// A message is decrypted, delivered and its session saved while sends
/// wait, so the two never step the same session at once. So `deliver`
/// must not wait for a [Client.sendText] or [Client.sendGroupText]: that
/// send would wait for `deliver` to finish, and neither would. A query
/// ([Client.lookUpUsers], [Client.lookUpGroupMembers]) is fine: its reply
/// is read while `deliver` runs.
typedef MessageReceiver = ({
  SignalSessionStore sessions,
  SenderKeyStore senderKeys,
  OwnSenderKeyStore ownSenderKeys,
  Future<void> Function(ReceivedMessage message) deliver,
});

/// Devices about to be sent to: those with a Signal address, a bundle for
/// each that had no session, and those with no address.
typedef _Recipients = ({
  List<({DeviceJid device, SignalAddress address})> devices,
  Map<SignalAddress, FetchedPreKeyBundle> bundles,
  List<MissedDevice> missed,
});

/// One message encrypted to several devices, and the sessions that stepped,
/// to save before it is sent.
typedef _EncryptedParts = ({
  List<DirectMessagePart> parts,
  List<({SignalAddress address, SessionRecord session})> stepped,
  List<MissedDevice> missed,
});

/// A linked device logged in with its saved credentials.
final class Client {
  Client._(
    this._credentials,
    this._save,
    this._receiver,
    this._sleep,
    this._random,
    this._clock,
    this._encrypter,
    this._askPhoneToResend,
    this._open,
    this._reconnect,
  );

  DeviceCredentials _credentials;
  final Future<void> Function(DeviceCredentials credentials) _save;
  final MessageReceiver? _receiver;
  final Future<void> Function(Duration duration) _sleep;
  final Random _random;
  final DateTime Function() _clock;
  final SignalEncrypter _encrypter;
  final bool _askPhoneToResend;
  final ConnectionOpener _open;
  final bool _reconnect;
  late final PartDecrypter _decrypt;

  final StreamController<ClientEvent> _events = StreamController();
  late WhatsAppConnection _connection;
  late InfoQueries _queries;
  Future<void>? _uploading;

  /// Completes when the client is asked to close, or ends by itself.
  final Completer<void> _closing = Completer();
  bool get _closed => _closing.isCompleted;

  /// Attempts to reconnect since a connection last lasted
  /// [steadyConnectionAge]: whatsmeow's AutoReconnectErrors.
  int _reconnectAttempts = 0;

  /// Whether the server has sent everything it held for this device, so a
  /// sender's answer with a directly given key can no longer be waiting.
  bool _offlineQueueEnded = false;

  /// Work that loads and saves Signal sessions and pre-keys, one piece at
  /// a time.
  final SessionStrand _strand = SessionStrand();

  /// How many retry receipts each message id has had from this client:
  /// whatsmeow's messageRetries.
  final Map<MessageId, int> _retries = {};

  /// What this client sent lately, to answer retry receipts with.
  final RecentlySent _recentlySent = RecentlySent();

  /// When a retry receipt without keys last had this client start a new
  /// Signal session with each device: whatsmeow's sessionRecreateHistory.
  final Map<SignalAddress, DateTime> _sessionsRestarted = {};

  /// Sent messages waiting for their ack, by id.
  final Map<MessageId, Completer<MessageSendAck>> _awaitingAcks = {};

  /// Everything that happens, in order, ending with [ClientEnded].
  Stream<ClientEvent> get events => _events.stream;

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
  /// new message ids and keys given in retry receipts; [newKeyPair] makes
  /// the keys a new outgoing Signal session starts from (random by
  /// default).
  ///
  /// With [askPhoneToResend], a message that won't decrypt, or that the
  /// sender sent this device no copy of, also gets a peer message asking
  /// the account's phone to send it, at its first retry receipt: whatsmeow's
  /// AutomaticMessageRerequestFromPhone, off by default as there.
  ///
  /// With [reconnect], a connection that ends is replaced by a new one, as
  /// whatsmeow's EnableAutoReconnect does, until [close]. Not when another
  /// connection took over, the phone unlinked this device, or the server
  /// refused the login for anything but trouble of its own. Off by default,
  /// unlike there: [LoggedIn] then comes once per connection, so a caller
  /// that acts on it has to expect it again.
  static Future<Client> start({
    required DeviceCredentials credentials,
    required Future<void> Function(DeviceCredentials credentials) save,
    MessageReceiver? receiver,
    ConnectionOpener? open,
    PartDecrypter? decrypt,
    Future<void> Function(Duration duration) sleep = _delay,
    Random? random,
    DateTime Function() clock = DateTime.now,
    Future<X25519KeyPair> Function()? newKeyPair,
    bool askPhoneToResend = false,
    bool reconnect = false,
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
    final client = Client._(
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
      askPhoneToResend,
      opener,
      reconnect,
    );
    client._decrypt =
        decrypt ?? await signalPartDecrypter(() => client._credentials);
    client._use(await opener(loginPayload(account)));
    unawaited(client._read());
    return client;
  }

  void _use(WhatsAppConnection connection) {
    _connection = connection;
    _queries = InfoQueries(connection.send, random: _random);
    _offlineQueueEnded = false;
  }

  /// The account this client is logged in as.
  Account get account => _credentials.account!; // checked in start

  /// The credentials as last saved.
  DeviceCredentials get credentials => _credentials;

  /// Closes the connection; [events] ends with [ClientEnded].
  Future<void> close() async {
    if (!_closed) _closing.complete();
    await _connection.close();
  }

  /// Asks the server [lookup] about [users], phone numbers or LIDs with no
  /// device: whatsmeow's usync. [UserSyncLookup.userInfo] on a phone number
  /// gives the LID behind it, as whatsmeow's GetUserInfo does. Throws [InfoQueryError] when the server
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

  /// Asks the server who is in [group] and how it addresses them:
  /// whatsmeow's GetGroupInfo. Throws [InfoQueryError] when the server
  /// refuses, as it does when this account is not a member, or its reply
  /// has no group.
  Future<GroupMembers> lookUpGroupMembers(UserAtServerJid group) async {
    if (group.server != JidServer.group) {
      throw ArgumentError.value(group, 'group', 'is not a group');
    }
    final reply = await _queries.request(
      InfoQueryNamespace.group,
      InfoQueryType.get,
      to: group,
      children: groupMembersRequest(),
    );
    return groupMembersOf(reply) ?? (throw InfoQueryError(reply));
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
  /// [ConnectionClosed] when the client ended before the message went
  /// out, in which case no session was stepped for it.
  Future<SentMessage> sendText(UserAtServerJid chat, String text) async {
    if (chat.server != JidServer.lid) {
      throw ArgumentError.value(chat, 'chat', 'is not a LID');
    }
    final sessions = _sendingReceiver.sessions;
    final account = this.account;
    final devices = await _devicesOf([
      chat,
      UserAtServerJid(account.lid.user, JidServer.lid),
    ]);
    final plaintexts = directTextPlaintexts(text, chat);
    final plaintextOf = {
      for (final recipient in directMessageRecipients(devices, account))
        recipient.device: recipient.ownDevice
            ? plaintexts.ours
            : plaintexts.theirs,
    };
    final recipients = await _recipientsAmong(sessions, plaintextOf.keys);

    final id = _newMessageId();
    final acked = Completer<MessageSendAck>();
    final encrypted = await _strand.run(() async {
      final encrypted = await _encryptParts(
        sessions,
        recipients,
        (device) => plaintextOf[device]!, // recipients are among its keys
      );
      if (encrypted.parts.isEmpty) {
        throw MessageNotSent(id, SendFailure.noDevices);
      }
      await _saveSessions(sessions, encrypted);
      _recentlySent.add(id, SentCopy(chat, plaintexts.theirs));
      await _sendAwaitingAck(
        id,
        acked,
        directTextMessageStanza(
          id: id,
          chat: chat,
          parts: encrypted.parts,
          account: account,
        ),
      );
      return encrypted;
    });
    return _sent(id, await _acceptance(id, acked), encrypted, devices);
  }

  /// Sends [text] to [group] and waits for the server to take it:
  /// whatsmeow's SendMessage through sendGroup.
  ///
  /// It looks up the members and their devices, encrypts the text once
  /// with this device's sender key for the group, made on the first send,
  /// and hands every device that key in a direct part each time, as
  /// whatsmeow does. The moved-on key and every session it steps are saved
  /// before the message goes out, so a crash never sends twice under one
  /// key.
  ///
  /// Needs a receiver, whose stores it shares. Throws as [sendText] does,
  /// and [MessageNotSent] for a group that addresses its members by phone
  /// number.
  Future<SentMessage> sendGroupText(UserAtServerJid group, String text) async {
    final account = this.account;
    final ownAddress = SignalAddress.of(account.lid);
    final name = ownAddress == null
        ? null
        : SenderKeyName.of(group, ownAddress);
    if (name == null) {
      throw ArgumentError.value(group, 'group', 'is not a group');
    }
    final receiver = _sendingReceiver;
    final sessions = receiver.sessions;
    final id = _newMessageId();
    final found = await lookUpGroupMembers(group);
    if (found.addressing == GroupAddressing.phoneNumber) {
      throw MessageNotSent(id, SendFailure.addressedByPhoneNumber);
    }
    final devices = groupDevices(
      await _devicesOf([for (final member in found.members) member.user]),
    );
    final recipients = await _recipientsAmong(sessions, [
      for (final device in devices)
        if (device != account.lid) device,
    ]);

    final acked = Completer<MessageSendAck>();
    final encrypted = await _strand.run(() async {
      final key =
          await receiver.ownSenderKeys.load(name) ??
          await OwnSenderKey.generate();
      // Taken before the text steps the key, so it opens this message.
      final keyPlaintext = senderKeyPlaintext(group, key.distribution());
      final encrypted = await _encryptParts(
        sessions,
        recipients,
        (_) => keyPlaintext,
      );
      if (encrypted.parts.isEmpty) {
        throw MessageNotSent(id, SendFailure.noDevices);
      }
      final plaintext = groupTextPlaintext(text);
      final message = await key.encrypt(padPlaintext(plaintext, _random));
      await receiver.ownSenderKeys.save(name, message.next);
      await _saveSessions(sessions, encrypted);
      _recentlySent.add(id, SentCopy(group, plaintext));
      await _sendAwaitingAck(
        id,
        acked,
        groupTextMessageStanza(
          id: id,
          group: group,
          keyParts: encrypted.parts,
          ciphertext: message.ciphertext,
          devices: devices,
          account: account,
        ),
      );
      return encrypted;
    });
    return _sent(id, await _acceptance(id, acked), encrypted, devices);
  }

  /// The receiver whose stores a send steps and saves.
  MessageReceiver get _sendingReceiver =>
      _receiver ??
      (throw StateError('sending needs a receiver, whose sessions it uses'));

  MessageId _newMessageId() => newMessageId(
    now: _clock(),
    ownUser: account.phoneNumberJid.user,
    random: _random,
  );

  /// Every device of [users], this one included when they list it.
  Future<List<DeviceJid>> _devicesOf(List<UserAtServerJid> users) async => [
    for (final user in await lookUpUsers(UserSyncLookup.devices, users))
      ...user.devices,
  ];

  /// [devices] ready to be encrypted to, fetching a bundle for each that
  /// has no session.
  Future<_Recipients> _recipientsAmong(
    SignalSessionStore sessions,
    Iterable<DeviceJid> devices,
  ) async {
    final addressed = <({DeviceJid device, SignalAddress address})>[];
    final missed = <MissedDevice>[];
    for (final device in devices) {
      switch (SignalAddress.of(device)) {
        case final address?:
          addressed.add((device: device, address: address));
        case null:
          missed.add((device: device, why: 'no Signal address'));
      }
    }
    final bundles = await _bundlesFor([
      for (final (:device, :address) in addressed)
        if (await sessions.load(address) == null) device,
    ]);
    return (devices: addressed, bundles: bundles, missed: missed);
  }

  /// Encrypts [plaintextOf] each device to it, padded, starting a session
  /// from its bundle where there is none. Saves nothing. Runs on
  /// [_strand].
  Future<_EncryptedParts> _encryptParts(
    SignalSessionStore sessions,
    _Recipients recipients,
    Uint8List Function(DeviceJid device) plaintextOf,
  ) async {
    final parts = <DirectMessagePart>[];
    final stepped = <({SignalAddress address, SessionRecord session})>[];
    final missed = [...recipients.missed];
    for (final (:device, :address) in recipients.devices) {
      // Loaded again here: a message read since the lookup may have
      // started a session with this device.
      var session = await sessions.load(address);
      if (session == null) {
        switch (recipients.bundles[address]) {
          case PreKeyBundleFetched(:final bundle):
            session = await _encrypter.startSession(null, bundle);
          case PreKeyBundleRefused(:final problem, :final detail):
            missed.add((device: device, why: '${problem.name}: $detail'));
            continue;
          case null:
            missed.add((device: device, why: 'no bundle came'));
            continue;
        }
      }
      final encrypted = await _encrypter.encrypt(
        session,
        padPlaintext(plaintextOf(device), _random),
      );
      stepped.add((address: address, session: encrypted.session));
      parts.add((
        device: device,
        ciphertext: encrypted.ciphertext,
        isPreKeyMessage: encrypted.isPreKeyMessage,
      ));
    }
    return (parts: parts, stepped: stepped, missed: missed);
  }

  Future<void> _saveSessions(
    SignalSessionStore sessions,
    _EncryptedParts encrypted,
  ) async {
    for (final (:address, :session) in encrypted.stepped) {
      await sessions.save(address, session);
    }
  }

  /// What [ack] says of the message [id], sent as [encrypted] with
  /// [devices] as its participant list.
  SentMessage _sent(
    MessageId id,
    MessageSendAck ack,
    _EncryptedParts encrypted,
    List<DeviceJid> devices,
  ) => (
    id: id,
    at: ack.at,
    reached: [for (final part in encrypted.parts) part.device],
    missed: encrypted.missed,
    deviceListCurrent:
        ack.phash == null || ack.phash == participantListHash(devices),
  );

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
      _emit(ClientTrouble('fetching pre-key bundles', error));
      return const {};
    }
  }

  /// Sends [stanza], the message [id], with [acked] waiting for its ack.
  /// It waits from before the send, since the ack can come back before the
  /// send returns, and stops waiting if the send throws. The client's end
  /// can fail [acked] before its sender listens, so it is marked handled
  /// here: the failure still reaches whoever awaits it later.
  Future<void> _sendAwaitingAck(
    MessageId id,
    Completer<MessageSendAck> acked,
    Node stanza,
  ) async {
    acked.future.ignore();
    _awaitingAcks[id] = acked;
    try {
      await _connection.send(stanza);
    } on Object {
      _awaitingAcks.remove(id);
      rethrow;
    }
  }

  /// The ack for the sent message [id], once [acked] has it. Throws
  /// [MessageNotSent] when it carries an error code or doesn't come within
  /// [infoQueryTimeout].
  Future<MessageSendAck> _acceptance(
    MessageId id,
    Completer<MessageSendAck> acked,
  ) async {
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
    return ack;
  }

  /// whatsmeow's immediateRequestMessageFromPhone, when [_askPhoneToResend]
  /// is on: a peer message to the account's phone asking it to send
  /// [message]. Runs on the strand, so it steps the phone's Signal session
  /// as a read would. As in whatsmeow, it uses the session already held
  /// with the phone and fetches no bundle; with none, or when anything
  /// fails, the trouble is reported and the caller goes on. The server's
  /// ack is awaited off the strand, since the read loop that brings it is
  /// waiting for the strand; one that never comes because the client
  /// ended is not reported, as [ClientEnded] says so.
  Future<void> _askPhone(
    MessageReceiver receiver,
    IncomingMessage message,
  ) async {
    if (!_askPhoneToResend) return;
    final account = this.account;
    final doing = 'asking the phone for ${message.id}';
    final id = newMessageId(
      now: _clock(),
      ownUser: account.phoneNumberJid.user,
      random: _random,
    );
    try {
      final phone = accountPhone(account);
      final address =
          SignalAddress.of(phone) ??
          (throw MessageNotSent(id, SendFailure.noDevices, 'no address'));
      final session =
          await receiver.sessions.load(address) ??
          (throw MessageNotSent(
            id,
            SendFailure.noDevices,
            'no Signal session with the phone',
          ));
      final encrypted = await _encrypter.encrypt(
        session,
        padPlaintext(
          phoneResendRequest(message, account).writeToBuffer(),
          _random,
        ),
      );
      await receiver.sessions.save(address, encrypted.session);
      final acked = Completer<MessageSendAck>();
      await _sendAwaitingAck(
        id,
        acked,
        peerMessageStanza(
          id: id,
          ciphertext: encrypted.ciphertext,
          isPreKeyMessage: encrypted.isPreKeyMessage,
          account: account,
        ),
      );
      _emit(PhoneAskedToResend(message.id, id));
      unawaited(() async {
        try {
          await _acceptance(id, acked);
        } on MessageNotSent catch (error) {
          if (error.failure != SendFailure.connectionEnded) {
            _emit(ClientTrouble(doing, error));
          }
        }
      }());
    } on Exception catch (error) {
      _emit(ClientTrouble(doing, error));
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

  /// Reads one connection after another until there is no next one, and
  /// ends the client whatever stops [_readNodes]: anything thrown out of
  /// it is reported as [ClientFailed], and the client still ends with
  /// [ClientEnded], instead of escaping a loop nobody awaits.
  Future<void> _read() async {
    try {
      var refused = await _readNodes();
      while (await _reconnected(refused)) {
        refused = await _readNodes();
      }
    } on Object catch (error, stack) {
      _emit(ClientFailed(error, stack));
    } finally {
      await _connection.close();
      if (!_closed) _closing.complete();
      _failWaiting();
      // The strand takes no more work and finishes what it has, so once
      // ClientEnded is out, nothing of this client writes the stores
      // again: a caller that logs in again after it never has two strands
      // on one Signal session store.
      await _strand.close();
      _emit(ClientEnded(await _connection.ended));
      await _events.close();
    }
  }

  /// Fails the requests and sends whose answers would have come on the
  /// connection that ended.
  void _failWaiting() {
    _queries.abandonAll();
    for (final MapEntry(key: id, value: waiting) in _awaitingAcks.entries) {
      waiting.completeError(MessageNotSent(id, SendFailure.connectionEnded));
    }
    _awaitingAcks.clear();
  }

  /// whatsmeow's autoReconnect: connects again, waiting longer after each
  /// failure, for as long as it takes. False when the client is to end
  /// instead: it was closed, or the way the connection ended, or the login
  /// was [refused], says another would fare no better.
  Future<bool> _reconnected(LoginRejected? refused) async {
    final end = await _connection.ended;
    final worthwhile = switch (end) {
      StreamReplacedEnd() || DeviceRemovedEnd() => false,
      StreamErrorEnd() ||
      SocketClosedEnd() ||
      SocketFailedEnd() ||
      PingsUnansweredEnd() ||
      UnreadableFrameEnd() ||
      SendFailedEnd() => refused == null || (refused.reason?.tryAgain ?? false),
    };
    if (!_reconnect || _closed || !worthwhile) return false;
    _failWaiting();
    _emit(ConnectionLost(end));
    // Work begun on the old connection finishes on it: left running, it
    // would send on the new one before its login.
    await _strand.run(() async {});
    while (true) {
      await Future.any([
        _sleep(reconnectDelayStep * _reconnectAttempts++),
        _closing.future,
      ]);
      if (_closed) return false;
      try {
        final opening = _open(loginPayload(account));
        final connection = await Future.any<WhatsAppConnection?>([
          opening,
          _closing.future.then((_) => null),
        ]);
        if (connection == null || _closed) {
          opening.then((late) => late.close()).ignore();
          return false;
        }
        _use(connection);
        return true;
      } on Exception catch (error) {
        _emit(ReconnectFailed(error));
      }
    }
  }

  /// Reads the connection to its end, and gives back the server's answer
  /// when it refused the login. As whatsmeow's handleFrame does, replies to
  /// queries and acks for sends are taken as they arrive, and every other
  /// node waits its turn in order for [_handleNodes]. So handling a node,
  /// `deliver` included, may wait for a query: its reply is not held up
  /// behind the node.
  Future<LoginRejected?> _readNodes() async {
    final connection = _connection;
    final waiting = StreamController<Node>();
    final handled = _handleNodes(connection, waiting.stream);
    // Handling that throws ends the connection, so the client ends as it
    // did when the two were one loop.
    handled
        .then<void>((_) {}, onError: (Object _) => connection.close())
        .ignore();
    await for (final node in connection.nodes) {
      if (_queries.takeReply(node)) continue;
      if (_takeAck(node)) continue;
      waiting.add(node);
    }
    await waiting.close();
    return handled;
  }

  /// Handles each node [_readNodes] queued, one at a time. Once [connection]
  /// has ended, the rest are dropped unhandled, as whatsmeow's
  /// handlerQueueLoop drops them: none is acked, so the server sends each
  /// again at the next login.
  Future<LoginRejected?> _handleNodes(
    WhatsAppConnection connection,
    Stream<Node> nodes,
  ) async {
    DateTime? loggedInAt;
    LoginRejected? refused;
    await for (final node in nodes) {
      if (connection.hasEnded) continue;
      if (loggedInAt == null) {
        switch (LoginAnswer.parse(node)) {
          case LoginAccepted():
            loggedInAt = _clock();
            _emit(const LoggedIn());
            unawaited(_afterLogin());
            unawaited(_keepAlive());
            continue;
          case final LoginRejected rejected:
            refused = rejected;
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
        await _strand.run(() => _receive(receiver, message));
        continue;
      }
      if (_ibStanza(node) case (:final offlineQueueSent)) {
        if (offlineQueueSent case final count?) {
          _emit(OfflineQueueSent(count));
          _offlineQueueEnded = true;
          await _retireGivenKeys(_clock());
        }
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
      if (_receiver case final receiver? when isRetryReceipt(node)) {
        // Not awaited, so a bundle fetch holds up no other node.
        unawaited(_answerRetryReceipt(receiver, node));
        continue;
      }
      if (receiptAcknowledgement(node) case final ack?) {
        await _send(ack);
        final receipts = IncomingReceipt.parse(node);
        for (final receipt in receipts) {
          _emit(ReceiptArrived(receipt));
        }
        if (receipts.isNotEmpty) continue;
      }
      if (callAcknowledgement(node) case final ack?) await _send(ack);
      _emit(NodeUnhandled(node));
    }
    if (loggedInAt != null &&
        _clock().difference(loggedInAt) >= steadyConnectionAge) {
      _reconnectAttempts = 0;
    }
    return refused;
  }

  /// whatsmeow's decryptMessages, in SynchronousAck's order: each part is
  /// decrypted, handed over, and only then kept, so the receipts that end
  /// it go out after everything they promise is on disk. A part that won't
  /// decrypt gets a retry receipt and an ack instead, so the sender
  /// encrypts the message again, and parts handed over before it are
  /// handed over again with the new copy. Anything else that stops part
  /// way sends no receipt, and the server sends it all again. A stanza
  /// that carries no copy for this device gets no retry receipt, since no
  /// resend would bring one: it is acked, as whatsmeow does, after the
  /// account's phone is asked for the message when [_askPhoneToResend] is
  /// on and the kind allows.
  Future<void> _receive(
    MessageReceiver receiver,
    IncomingMessage message,
  ) async {
    if (message.unavailable case final kind?) {
      _emit(MessageUnavailable(message.id, kind));
      if (kind.askPhone) await _askPhone(receiver, message);
      await _send(acknowledgementOf(message.node));
      return;
    }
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
                receiver,
                message,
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
        } else {
          if (content case E2EContent(:final message)) {
            protocolFromPeer |= message.hasProtocolMessage();
          }
          if (content case E2EContent(message: final carried)
              when fromUs && address.device == 0) {
            final answer = phoneResendAnswerIn(carried);
            if (answer != null &&
                !await _deliverAnswer(receiver, message.id, index, answer)) {
              return;
            }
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
      _emit(ClientTrouble('receiving message ${message.id}', error));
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

  /// whatsmeow's handlePlaceholderResendResponse: hands over each message
  /// in [answer], which the account's phone sent in part [part] of message
  /// [id]. One that can't be read is reported and skipped. False when
  /// `deliver` threw, so the phone's message must be left on the server.
  Future<bool> _deliverAnswer(
    MessageReceiver receiver,
    MessageId id,
    int part,
    e2e.PeerDataOperationRequestResponseMessage answer,
  ) async {
    for (final result in answer.peerDataOperationResult) {
      final ReceivedMessage message;
      try {
        message = messageFromPhone(
          result,
          request:
              MessageId.parse(answer.stanzaID) ??
              (throw const FormatException('no readable request id')),
          account: account,
        );
      } on FormatException catch (error) {
        _emit(ClientTrouble("reading the phone's answer $id", error));
        continue;
      }
      try {
        await receiver.deliver(message);
      } on Object catch (error, stack) {
        _emit(DeliverFailed(id, part, error, stack));
        return false;
      }
    }
    return true;
  }

  /// whatsmeow's sendRetryReceipt, then the ack, so the server drops the
  /// copy. Each copy of [message] that won't decrypt is the next try,
  /// counted here by id; on a message's first copy here, a count the
  /// stanza carries is trusted, so a resend after a restart goes on from
  /// it. At [retryReceiptLimit] no receipt goes, only the ack. From the
  /// second try on, or at once [withKeys], the receipt carries a fresh
  /// one-time pre-key, saved before it goes out; with no pre-key id free
  /// it goes without one, as whatsmeow's does when GenOnePreKey fails.
  /// The first try also asks the account's phone, before the receipt, as
  /// whatsmeow does with SynchronousAck.
  Future<void> _answerUndecryptable(
    MessageReceiver receiver,
    IncomingMessage message,
    SignalDecryptException error, {
    required bool withKeys,
  }) async {
    var tries = (_retries[message.id] ?? 0) + 1;
    if (tries == 1 && message.retryCount > 0) tries = message.retryCount + 1;
    _retries[message.id] = tries;
    final ack = acknowledgementOf(message.node);
    if (tries >= retryReceiptLimit) {
      _emit(MessageAbandoned(message.id, tries - 1, error));
      await _send(ack);
      return;
    }
    if (tries == 1) await _askPhone(receiver, message);
    Node? keys;
    if (tries > 1 || withKeys) {
      switch (await _credentials.oneTimePreKeys.giveDirectly(_clock())) {
        case (final held, final given):
          await _keep(_credentials.withOneTimePreKeys(held));
          keys = await retryReceiptKeys(_credentials.keys, given, account);
        case null:
          _emit(
            ClientTrouble(
              'giving a pre-key in the retry receipt for ${message.id}',
              const PreKeyIdsFull(),
            ),
          );
      }
    }
    final receipt = retryReceipt(
      message,
      account,
      count: tries,
      registrationId: _credentials.keys.registrationId,
      keys: keys,
    );
    if (!await _send(receipt)) return;
    _emit(RetryReceiptSent(message.id, tries, error, withKeys: keys != null));
    await _send(ack);
  }

  /// whatsmeow's tryHandleRetryReceipt: sends the message [node] asks for
  /// again, then acks [node]. A request that can't be met is reported and
  /// acked too, since asking again would go no better.
  Future<void> _answerRetryReceipt(MessageReceiver receiver, Node node) async {
    await _trying('answering a retry receipt', () => _resend(receiver, node));
    if (!_closed) await _send(acknowledgementOf(node));
  }

  /// whatsmeow's handleRetryReceipt. The device gets the message in a
  /// direct part, even in a group, and the group's sender key with it.
  Future<void> _resend(MessageReceiver receiver, Node node) async {
    final receipt =
        IncomingRetryReceipt.parse(node) ??
        (throw FormatException('malformed retry receipt', '$node'));
    final IncomingRetryReceipt(:id, :device, :chat) = receipt;
    final account = this.account;
    final ownDevice =
        device.user == account.lid.user ||
        device.user == account.phoneNumberJid.user;
    final copy = _recentlySent[id];
    // Our own device's receipt comes from itself, not from the chat.
    if (copy == null || (copy.chat != chat && !ownDevice)) {
      throw MessageNotResent(id, device, 'not among the messages sent lately');
    }
    if (copy.askedBy(device) >= resendLimit) {
      throw MessageNotResent(id, device, 'it has asked too many times');
    }
    final address =
        SignalAddress.of(device) ??
        (throw MessageNotResent(id, device, 'no Signal address'));
    final sessions = receiver.sessions;
    final bundle = switch (await _bundleToResend(sessions, receipt, address)) {
      PreKeyBundleFetched(:final bundle) => bundle,
      PreKeyBundleRefused(:final problem, :final detail) =>
        throw MessageNotResent(id, device, '${problem.name}: $detail'),
      null => null,
    };
    await _strand.run(() async {
      final before = await sessions.load(address);
      final session = bundle == null
          ? before
          : await _encrypter.startSession(before, bundle);
      if (session == null) {
        throw MessageNotResent(id, device, 'its session is gone');
      }
      final encrypted = await _encrypter.encrypt(
        session,
        padPlaintext(
          resendPlaintext(
            copy.plaintext,
            chat: copy.chat,
            ownDevice: ownDevice,
            distribution: await _ownDistribution(receiver, copy.chat),
          ),
          _random,
        ),
      );
      await sessions.save(address, encrypted.session);
      if (_identityChanged(before, encrypted.session)) {
        _emit(IdentityChanged(device));
      }
      await _connection.send(
        resendStanza(
          receipt,
          ciphertext: encrypted.ciphertext,
          isPreKeyMessage: encrypted.isPreKeyMessage,
          account: account,
        ),
      );
    });
    _emit(
      MessageResent(
        id,
        device,
        tries: receipt.count,
        newSession: bundle != null,
      ),
    );
  }

  /// The bundle to start a new session from before answering [receipt]:
  /// the one it carries, or one fetched when whatsmeow's
  /// shouldRecreateSession says to, which is when there is no session, or
  /// from the second try on when none was restarted in the last hour. Null
  /// to go on in the session there is.
  Future<FetchedPreKeyBundle?> _bundleToResend(
    SignalSessionStore sessions,
    IncomingRetryReceipt receipt,
    SignalAddress address,
  ) async {
    if (receipt.bundle case final carried?) return carried;
    final now = _clock();
    if (await sessions.load(address) != null) {
      if (receipt.count < 2) return null;
      final last = _sessionsRestarted[address];
      if (last != null && now.difference(last) <= sessionRestartInterval) {
        return null;
      }
    }
    _sessionsRestarted[address] = now;
    return (await fetchPreKeyBundles([receipt.device])).firstOrNull ??
        (throw MessageNotResent(receipt.id, receipt.device, 'no bundle came'));
  }

  /// This device's sender key for [chat] as it is now, or null when [chat]
  /// is not a group or has none.
  Future<Uint8List?> _ownDistribution(
    MessageReceiver receiver,
    UserAtServerJid chat,
  ) async {
    final ownAddress = SignalAddress.of(account.lid);
    final name = ownAddress == null ? null : SenderKeyName.of(chat, ownAddress);
    if (name == null) return null;
    return (await receiver.ownSenderKeys.load(name))?.distribution();
  }

  /// whatsmeow's processProtocolParts: a sender-key distribution in
  /// [carried], or in the message it wraps when sent from this account's
  /// own device, joins [group]'s record. One that will not parse is
  /// reported and skipped, as whatsmeow logs and skips it.

  Future<void> _keepSenderKey(
    MessageReceiver receiver,
    MessageId id,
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
        ClientTrouble(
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
    final batch = await _strand.run(() async {
      final next = await _credentials.oneTimePreKeys.nextUpload(
        first ? firstPreKeyBatchSize : preKeyBatchSize,
      );
      if (next == null) return null;
      final (held, batch) = next;
      await _keep(_credentials.withOneTimePreKeys(held));
      return batch;
    });
    if (batch == null) {
      _emit(const ClientTrouble('uploading pre-keys', PreKeyIdsFull()));
      return;
    }
    await _queries.request(
      InfoQueryNamespace.encrypt,
      InfoQueryType.set,
      children: await preKeyUpload(_credentials.keys, batch),
    );
    final ids = [for (final key in batch) key.id];
    await _strand.run(
      () => _keep(
        _credentials.withOneTimePreKeys(
          _credentials.oneTimePreKeys.uploaded(ids),
        ),
      ),
    );
    _emit(PreKeysUploaded(ids));
  }

  /// Deletes the directly given keys held for [givenKeyLife] at [now].
  Future<void> _retireGivenKeys(DateTime now) => _strand.run(() async {
    final (held, retired) = _credentials.oneTimePreKeys.retireGiven(now);
    if (retired.isEmpty) return;
    await _keep(_credentials.withOneTimePreKeys(held));
    _emit(GivenPreKeysRetired(retired));
  });

  Future<void> _keep(DeviceCredentials credentials) async {
    await _save(credentials);
    _credentials = credentials;
  }

  /// whatsmeow's keepAliveLoop: an empty `w:p` iq every 20 to 30 seconds,
  /// for as long as this connection is the client's. When reconnecting is
  /// on, [longestWithoutPingAnswer] ends the connection.
  Future<void> _keepAlive() async {
    final connection = _connection;
    var lastAnswer = _clock();
    while (true) {
      await _sleep(Duration(milliseconds: 20000 + _random.nextInt(10000)));
      if (_closed || !identical(connection, _connection)) return;
      await _trying('pinging the server', () async {
        try {
          await _queries.request(
            InfoQueryNamespace.keepAlive,
            InfoQueryType.get,
            timeout: pingAnswerDeadline,
          );
        } on InfoQueryError {
          lastAnswer = _clock(); // refused, but answered
          rethrow;
        }
        lastAnswer = _clock();
        if (_offlineQueueEnded) await _retireGivenKeys(_clock());
      });
      if (_reconnect &&
          _clock().difference(lastAnswer) > longestWithoutPingAnswer) {
        await connection.close(const PingsUnansweredEnd());
        return;
      }
    }
  }

  /// Work started before the end can finish after it; its events are
  /// dropped, since [ClientEnded] is last.
  void _emit(ClientEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  /// Sends [node] and says whether it went; false when the connection is
  /// gone, and the failure is reported as [ClientTrouble].
  Future<bool> _send(Node node) async {
    try {
      await _connection.send(node);
      return true;
    } on Exception catch (error) {
      _emit(ClientTrouble('sending ${node.tag}', error));
      return false;
    }
  }

  Future<void> _trying(String doing, Future<void> Function() action) async {
    try {
      await action();
    } on InfoQueryUnanswered {
      // The connection ended; ConnectionLost or ClientEnded says so.
    } on ConnectionClosed {
      // As above.
    } on Exception catch (error) {
      if (!_closed) _emit(ClientTrouble(doing, error));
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

/// What an `<ib>` stanza says, or null when [node] is not one. Only the
/// count in `<ib><offline count=N/></ib>`, the server's mark that its
/// offline queue is done, is acted on here; as in whatsmeow's handleIB
/// (connectionevents.go), any other `<ib>` is read and never answered.
({int? offlineQueueSent})? _ibStanza(Node node) {
  // wire-ok: the stanza tag, read where the node arrives
  if (node.tag != 'ib') return null;
  // wire-ok: the child tag, read where the node arrives
  final offline = node.child('offline');
  if (offline == null) return (offlineQueueSent: null);
  return (
    offlineQueueSent: switch (offline.attributes['count']) {
      TextValue(:final text) => int.tryParse(text) ?? 0,
      JidValue() || null => 0,
    },
  );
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
