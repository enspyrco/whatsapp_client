// The receiving half of a Signal session: set one up from a pre-key
// message, and decrypt messages inside it, stepping the ratchet when the
// sender's ratchet key changes. Ported from go.mau.fi/libsignal v0.2.3
// session/Session.go (processV3), ratchet/Ratchet.go
// (CalculateReceiverSession) and session/SessionCipher.go.
//
// Every operation takes a session and returns a new one, so a message that
// fails to decrypt leaves the session it was tried against unchanged.
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'key_agreement.dart';
import 'one_time_pre_keys.dart';
import 'ratchet_keys.dart';
import 'signal_session.dart';
import 'signal_wire.dart';

/// How far ahead of its chain a message may be: libsignal's
/// maxFutureMessages.
const int maxSkippedMessages = 2000;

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
        session.all.any((state) => bytesEqual(state.baseKey, message.baseKey));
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
          : session.replacedBy(decrypted),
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
        return (record.replacedBy(state, dropping: old), plaintext);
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
      // Any message read in the session means the other device has it, so
      // this device stops sending pre-key messages in it.
      return (
        stepped.copyWith(acknowledged: true),
        Uint8List.fromList(plaintext),
      );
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
    if (state.chainFor(theirRatchetKey) != null) return state;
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
    return state.copyWith(
      rootKey: sending.rootKey,
      receiverChains: List.unmodifiable(
        chains.length > maxReceiverChains
            ? chains.sublist(chains.length - maxReceiverChains)
            : chains,
      ),
      // Go computes index - 1 in uint32, so a chain never sent on gives
      // 2^32 - 1, not 0; it goes on the wire, and whatsmeow sends it.
      previousCounter: (senderIndex - 1) & 0xffffffff,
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
    final chain = state.chainFor(message.ratchetKey)!; // just ensured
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
        state.replacingChain(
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
      state.replacingChain(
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

bool _equalInConstantTime(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var difference = 0;
  for (var i = 0; i < a.length; i++) {
    difference |= a[i] ^ b[i];
  }
  return difference == 0;
}
