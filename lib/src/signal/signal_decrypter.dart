// The receiving half of a Signal session: set one up from a pre-key
// message, and decrypt messages inside it, stepping the ratchet when the
// sender's ratchet key changes. Ported from go.mau.fi/libsignal v0.2.3
// session/Session.go (processV3), ratchet/Ratchet.go
// (CalculateReceiverSession) and session/SessionCipher.go.
//
// Every operation takes a session and returns a new one, so a message that
// fails to decrypt leaves the session it was tried against unchanged.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';

import 'json_bytes.dart';
import 'key_agreement.dart';
import 'one_time_pre_keys.dart';
import 'ratchet_keys.dart';
import 'signal_wire.dart';

/// How far ahead of its chain a message may be: libsignal's
/// maxFutureMessages.
const int maxSkippedMessages = 2000;

/// How many skipped messages' keys a chain keeps: maxMessageKeys.
const int maxKeptMessageKeys = 2000;

/// How many receiving chains a session keeps: maxReceiverChains.
const int maxReceiverChains = 5;

/// How many replaced sessions a record keeps: archivedStatesMaxLength.
const int maxArchivedSessions = 40;

final _aesCbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);

/// Why a message could not be decrypted.
enum DecryptFailure {
  /// The bytes are not a message of the kind they arrived as.
  malformed,

  /// It needs something this device does not do yet, such as a Kyber
  /// (PQXDH) pre-key.
  unsupported,

  /// A SignalMessage arrived with no session to read it in.
  noSession,

  /// The sender used a signed pre-key this device does not have.
  unknownSignedPreKey,

  /// The sender used a one-time pre-key this device no longer holds.
  unknownOneTimePreKey,

  /// Its keys were already used: a message delivered twice.
  duplicate,

  /// It is more than [maxSkippedMessages] ahead of its chain.
  tooFarAhead,

  /// Its MAC is wrong: not for this session, or altered.
  badMac,

  /// The MAC held but the ciphertext did not decrypt.
  badCiphertext,

  /// A group message under a sender key this device was never given.
  noSenderKey,

  /// A group message whose signature does not match its sender key.
  badSignature,

  /// A group message sent before this device was given the sender key,
  /// which it can never read.
  beforeSenderKey,
}

final class SignalDecryptException implements Exception {
  const SignalDecryptException(this.failure, [this.detail = '']);

  final DecryptFailure failure;
  final String detail;

  @override
  String toString() =>
      'SignalDecryptException: ${failure.name}'
      '${detail.isEmpty ? '' : ' ($detail)'}';
}

/// The keys for one of the sender's ratchet keys, and the keys of the
/// messages on it that were skipped and have not arrived yet.
final class ReceiverChain {
  const ReceiverChain(this.theirRatchetKey, this.chainKey, this.skipped);

  final Uint8List theirRatchetKey;
  final ChainKey chainKey;
  final List<MessageKeys> skipped;

  static ReceiverChain fromJson(JsonObject json) {
    final skipped = json.objects('skipped');
    if (skipped.length > maxKeptMessageKeys) {
      throw JsonFieldException('skipped', 'at most $maxKeptMessageKeys');
    }
    return ReceiverChain(
      json.bytes('theirRatchetKey', 32),
      ChainKey.fromJson(json.object('chainKey')),
      List.unmodifiable(skipped.map(MessageKeys.fromJson)),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'theirRatchetKey': base64.encode(theirRatchetKey),
    'chainKey': chainKey.toJson(),
    'skipped': [for (final keys in skipped) keys.toJson()],
  });
}

/// One session with one sender device.
final class SessionState {
  const SessionState({
    required this.rootKey,
    required this.localIdentity,
    required this.remoteIdentity,
    required this.baseKey,
    required this.remoteRegistrationId,
    required this.senderRatchet,
    required this.senderChain,
    required this.previousCounter,
    required this.receiverChains,
  });

  final Uint8List rootKey;

  /// This device's identity public key.
  final Uint8List localIdentity;

  /// The sender's identity public key.
  final Uint8List remoteIdentity;

  /// The sender's base key from the pre-key message that set this up.
  final Uint8List baseKey;
  final int remoteRegistrationId;

  /// This device's current ratchet key: the signed pre-key until the first
  /// message arrives.
  final X25519KeyPair senderRatchet;
  final ChainKey senderChain;
  final int previousCounter;

  /// Oldest first.
  final List<ReceiverChain> receiverChains;

  SessionState _with({
    Uint8List? rootKey,
    X25519KeyPair? senderRatchet,
    ChainKey? senderChain,
    int? previousCounter,
    List<ReceiverChain>? receiverChains,
  }) => SessionState(
    rootKey: rootKey ?? this.rootKey,
    localIdentity: localIdentity,
    remoteIdentity: remoteIdentity,
    baseKey: baseKey,
    remoteRegistrationId: remoteRegistrationId,
    senderRatchet: senderRatchet ?? this.senderRatchet,
    senderChain: senderChain ?? this.senderChain,
    previousCounter: previousCounter ?? this.previousCounter,
    receiverChains: receiverChains ?? this.receiverChains,
  );

  ReceiverChain? _chainFor(Uint8List theirRatchetKey) {
    for (final chain in receiverChains) {
      if (_equal(chain.theirRatchetKey, theirRatchetKey)) return chain;
    }
    return null;
  }

  static Future<SessionState> fromJson(JsonObject json) async {
    final chains = json.objects('receiverChains');
    if (chains.length > maxReceiverChains) {
      throw JsonFieldException('receiverChains', 'at most $maxReceiverChains');
    }
    final previousCounter = json.integer('previousCounter');
    if (previousCounter < 0) {
      throw JsonFieldException('previousCounter', 'a counter of 0 or more');
    }
    return SessionState(
      rootKey: json.bytes('rootKey', 32),
      localIdentity: json.bytes('localIdentity', 32),
      remoteIdentity: json.bytes('remoteIdentity', 32),
      baseKey: json.bytes('baseKey', 32),
      remoteRegistrationId: json.integer('remoteRegistrationId'),
      senderRatchet: await X25519KeyPair.fromPrivateKey(
        json.bytes('senderRatchet', 32),
      ),
      senderChain: ChainKey.fromJson(json.object('senderChain')),
      previousCounter: previousCounter,
      receiverChains: List.unmodifiable(chains.map(ReceiverChain.fromJson)),
    );
  }

  /// The ratchet's private key is in it: store it owner-only.
  JsonObject toJson() => JsonObject.of({
    'rootKey': base64.encode(rootKey),
    'localIdentity': base64.encode(localIdentity),
    'remoteIdentity': base64.encode(remoteIdentity),
    'baseKey': base64.encode(baseKey),
    'remoteRegistrationId': remoteRegistrationId,
    'senderRatchet': base64.encode(senderRatchet.privateKey),
    'senderChain': senderChain.toJson(),
    'previousCounter': previousCounter,
    'receiverChains': [for (final chain in receiverChains) chain.toJson()],
  });

  SessionState _replacingChain(ReceiverChain chain) => _with(
    receiverChains: [
      for (final c in receiverChains)
        _equal(c.theirRatchetKey, chain.theirRatchetKey) ? chain : c,
    ],
  );
}

/// The current session with a sender device, and the sessions it replaced,
/// newest first, which a late message may still need.
final class SessionRecord {
  const SessionRecord(this.current, [this.archived = const []]);

  final SessionState current;
  final List<SessionState> archived;

  Iterable<SessionState> get _all => [current, ...archived];

  /// [state] becomes current and the old current is archived.
  SessionRecord _replacedBy(SessionState state, {SessionState? dropping}) {
    final archived = [
      current,
      for (final old in this.archived)
        if (!identical(old, dropping)) old,
    ];
    return SessionRecord(
      state,
      List.unmodifiable(archived.take(maxArchivedSessions)),
    );
  }

  static Future<SessionRecord> fromJson(JsonObject json) async {
    final archived = json.objects('archived');
    if (archived.length > maxArchivedSessions) {
      throw JsonFieldException('archived', 'at most $maxArchivedSessions');
    }
    return SessionRecord(
      await SessionState.fromJson(json.object('current')),
      List.unmodifiable([
        for (final state in archived) await SessionState.fromJson(state),
      ]),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'current': current.toJson(),
    'archived': [for (final state in archived) state.toJson()],
  });
}

/// What a decryption gives back.
typedef Decrypted = ({
  Uint8List plaintext,
  SessionRecord session,

  /// The one-time pre-key that set the session up: delete it once
  /// [session] is saved.
  PreKeyId? usedPreKey,
});

/// This device's keys, as a Signal receiver needs them.
final class SignalDecrypter {
  SignalDecrypter({
    required this.identity,
    required this.signedPreKeyId,
    required this.signedPreKey,
    required this.oneTimePreKey,
    Future<X25519KeyPair> Function()? newRatchetKey,
  }) : _newRatchetKey = newRatchetKey ?? X25519KeyPair.generate;

  final KeyAgreement identity;
  final int signedPreKeyId;
  final X25519KeyPair signedPreKey;

  /// The private half of the one-time pre-key with this id, or null when
  /// this device does not hold it.
  final Future<KeyAgreement?> Function(PreKeyId id) oneTimePreKey;

  final Future<X25519KeyPair> Function() _newRatchetKey;

  /// Decrypts a pre-key message, setting up its session unless [session]
  /// already holds one with the same base key.
  Future<Decrypted> decryptPreKeyMessage(
    SessionRecord? session,
    PreKeySignalMessage message,
  ) async {
    final existing =
        session != null &&
        session._all.any((state) => _equal(state.baseKey, message.baseKey));
    if (existing) {
      final (record, plaintext) = await _decryptInRecord(
        session,
        message.message,
      );
      return (plaintext: plaintext, session: record, usedPreKey: null);
    }
    final state = await _receiverSession(message);
    final (decrypted, plaintext) = await _decryptInState(
      state,
      message.message,
    );
    return (
      plaintext: plaintext,
      session: session == null
          ? SessionRecord(decrypted)
          : session._replacedBy(decrypted),
      usedPreKey: message.preKeyId,
    );
  }

  /// Decrypts a message in [session], current state first, then the
  /// archived ones, newest first.
  Future<Decrypted> decryptMessage(
    SessionRecord? session,
    SignalMessage message,
  ) async {
    if (session == null) {
      throw const SignalDecryptException(DecryptFailure.noSession);
    }
    final (record, plaintext) = await _decryptInRecord(session, message);
    return (plaintext: plaintext, session: record, usedPreKey: null);
  }

  Future<(SessionRecord, Uint8List)> _decryptInRecord(
    SessionRecord record,
    SignalMessage message,
  ) async {
    SignalDecryptException? firstFailure;
    try {
      final (state, plaintext) = await _decryptInState(record.current, message);
      return (SessionRecord(state, record.archived), plaintext);
    } on SignalDecryptException catch (failure) {
      if (failure.failure == DecryptFailure.duplicate) rethrow;
      firstFailure = failure;
    }
    for (final old in record.archived) {
      try {
        final (state, plaintext) = await _decryptInState(old, message);
        return (record._replacedBy(state, dropping: old), plaintext);
      } on SignalDecryptException catch (failure) {
        if (failure.failure == DecryptFailure.duplicate) rethrow;
      }
    }
    throw firstFailure;
  }

  /// libsignal's CalculateReceiverSession: the root and first chain from
  /// three or four Diffie-Hellman agreements, behind 32 bytes of 0xff.
  Future<SessionState> _receiverSession(PreKeySignalMessage message) async {
    if (message.signedPreKeyId != signedPreKeyId) {
      throw SignalDecryptException(
        DecryptFailure.unknownSignedPreKey,
        'id ${message.signedPreKeyId}',
      );
    }
    final preKeyId = message.preKeyId;
    final oneTime = preKeyId == null ? null : await oneTimePreKey(preKeyId);
    if (preKeyId != null && oneTime == null) {
      throw SignalDecryptException(
        DecryptFailure.unknownOneTimePreKey,
        'id $preKeyId',
      );
    }
    final secret = BytesBuilder(copy: false)
      ..add(List.filled(32, 0xff))
      ..add(await signedPreKey.agree(message.identityKey))
      ..add(await identity.agree(message.baseKey))
      ..add(await signedPreKey.agree(message.baseKey));
    if (oneTime != null) secret.add(await oneTime.agree(message.baseKey));
    final derived = await hkdfSha256(
      secret.takeBytes(),
      salt: const [],
      info: 'WhisperText',
      length: 64,
    );
    return SessionState(
      rootKey: Uint8List.sublistView(derived, 0, 32),
      localIdentity: identity.publicKey,
      remoteIdentity: message.identityKey,
      baseKey: message.baseKey,
      remoteRegistrationId: message.registrationId,
      senderRatchet: signedPreKey,
      senderChain: ChainKey(Uint8List.sublistView(derived, 32, 64), 0),
      previousCounter: 0,
      receiverChains: const [],
    );
  }

  Future<(SessionState, Uint8List)> _decryptInState(
    SessionState state,
    SignalMessage message,
  ) async {
    final withChain = await _withReceiverChain(state, message.ratchetKey);
    final (stepped, keys) = await _messageKeys(withChain, message);
    final expected = await hmacSha256(keys.macKey, [
      ...publicKeyToWire(state.remoteIdentity),
      ...publicKeyToWire(state.localIdentity),
      ...message.macInput,
    ]);
    if (!_equalInConstantTime(
      expected.sublist(0, signalMacLength),
      message.mac,
    )) {
      throw const SignalDecryptException(DecryptFailure.badMac);
    }
    try {
      final plaintext = await _aesCbc.decrypt(
        SecretBox(message.ciphertext, nonce: keys.iv, mac: Mac.empty),
        secretKey: SecretKey(keys.cipherKey),
      );
      return (stepped, Uint8List.fromList(plaintext));
    } on SecretBoxPaddingError catch (error) {
      throw SignalDecryptException(DecryptFailure.badCiphertext, '$error');
    }
  }

  /// libsignal's getOrCreateChainKey: a new ratchet key from the sender
  /// steps the root twice, once to receive on it and once to send on a
  /// new key of this device's.
  Future<SessionState> _withReceiverChain(
    SessionState state,
    Uint8List theirRatchetKey,
  ) async {
    if (state._chainFor(theirRatchetKey) != null) return state;
    final receiving = await stepRoot(
      state.rootKey,
      theirRatchetKey,
      state.senderRatchet,
    );
    final ourNewRatchet = await _newRatchetKey();
    final sending = await stepRoot(
      receiving.rootKey,
      theirRatchetKey,
      ourNewRatchet,
    );
    final chains = [
      ...state.receiverChains,
      ReceiverChain(theirRatchetKey, receiving.chainKey, const []),
    ];
    final senderIndex = state.senderChain.index;
    return state._with(
      rootKey: sending.rootKey,
      receiverChains: List.unmodifiable(
        chains.length > maxReceiverChains
            ? chains.sublist(chains.length - maxReceiverChains)
            : chains,
      ),
      previousCounter: senderIndex > 0 ? senderIndex - 1 : 0,
      senderRatchet: ourNewRatchet,
      senderChain: sending.chainKey,
    );
  }

  /// libsignal's getOrCreateMessageKeys: a skipped message's saved keys, or
  /// the chain advanced to [message]'s counter, saving the keys it passes.
  Future<(SessionState, MessageKeys)> _messageKeys(
    SessionState state,
    SignalMessage message,
  ) async {
    final chain = state._chainFor(message.ratchetKey)!; // just ensured
    final counter = message.counter;
    if (chain.chainKey.index > counter) {
      final saved = chain.skipped.where((k) => k.index == counter).firstOrNull;
      if (saved == null) {
        throw SignalDecryptException(
          DecryptFailure.duplicate,
          'chain at ${chain.chainKey.index}, message $counter',
        );
      }
      return (
        state._replacingChain(
          ReceiverChain(chain.theirRatchetKey, chain.chainKey, [
            for (final k in chain.skipped)
              if (!identical(k, saved)) k,
          ]),
        ),
        saved,
      );
    }
    if (counter - chain.chainKey.index > maxSkippedMessages) {
      throw SignalDecryptException(
        DecryptFailure.tooFarAhead,
        'chain at ${chain.chainKey.index}, message $counter',
      );
    }
    var key = chain.chainKey;
    final skipped = [...chain.skipped];
    while (key.index < counter) {
      skipped.add(await key.messageKeys());
      key = await key.next();
    }
    final kept = skipped.length > maxKeptMessageKeys
        ? skipped.sublist(skipped.length - maxKeptMessageKeys)
        : skipped;
    return (
      state._replacingChain(
        ReceiverChain(
          chain.theirRatchetKey,
          await key.next(),
          List.unmodifiable(kept),
        ),
      ),
      await key.messageKeys(),
    );
  }
}

bool _equal(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

bool _equalInConstantTime(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var difference = 0;
  for (var i = 0; i < a.length; i++) {
    difference |= a[i] ^ b[i];
  }
  return difference == 0;
}
