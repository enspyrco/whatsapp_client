// Group messages: each sender encrypts once under its own sender key, a
// hash chain whose start it hands to every member inside a direct
// message (a sender-key distribution message), and signs each message.
// Ported from go.mau.fi/libsignal v0.2.3 groups/ (GroupCipher.go,
// GroupSessionBuilder.go, ratchet/, state/record/), with two rules from
// signalapp/libsignal rust/protocol (sender_keys.rs, protocol.rs) where
// they differ; each is named where it is applied.
//
// Every operation returns a new record, so a message that fails leaves
// the record it was tried against unchanged.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';
import 'package:protobuf/protobuf.dart';

import '../crypto/xeddsa.dart';
import '../proto/WhisperTextProtocol.pb.dart' as wire;
import 'json_bytes.dart';
import 'ratchet_keys.dart';
import 'signal_decrypter.dart';
import 'signal_session.dart';
import 'signal_wire.dart';

/// How many sender keys a record keeps for one sender: maxStates.
const int maxSenderKeys = 5;

/// A sender-key message's signature: XEdDSA, 64 bytes.
const int senderKeySignatureLength = 64;

final _aesCbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);

/// The start of a sender's chain: its id, where the chain is, the chain
/// key there, and the key the sender signs with.
final class SenderKeyDistribution {
  const SenderKeyDistribution._(
    this.keyId,
    this.iteration,
    this.chainKey,
    this.signingKey,
  );

  final int keyId;
  final int iteration;

  /// 32 bytes.
  final Uint8List chainKey;

  /// The signing public key, 32 bytes.
  final Uint8List signingKey;

  /// The message [bytes] hold, or null when they are not a version-3
  /// distribution message with a 32-byte chain key and a signing key.
  static SenderKeyDistribution? parse(List<int> bytes) {
    if (bytes.length < 2) return null;
    if (bytes[0] >> 4 != signalVersion) return null;
    final wire.SenderKeyDistributionMessage proto;
    try {
      proto = wire.SenderKeyDistributionMessage.fromBuffer(bytes.sublist(1));
    } on InvalidProtocolBufferException {
      return null;
    }
    if (!proto.hasId() || !proto.hasIteration()) return null;
    if (proto.chainKey.length != 32) return null;
    final signingKey = publicKeyFromWire(proto.signingKey);
    if (signingKey == null) return null;
    return SenderKeyDistribution._(
      proto.id,
      proto.iteration,
      Uint8List.fromList(proto.chainKey),
      signingKey,
    );
  }
}

/// One group message: which of the sender's keys, where in its chain, the
/// ciphertext, and the signature over every byte before it.
final class SenderKeyMessage {
  const SenderKeyMessage._(
    this.keyId,
    this.iteration,
    this.ciphertext,
    this.signed,
    this.signature,
  );

  final int keyId;
  final int iteration;

  /// AES-256-CBC with PKCS#7 padding.
  final Uint8List ciphertext;

  /// The bytes the signature covers, as they arrived. Go libsignal checks
  /// a re-encoding of them; Rust libsignal checks these, which are what
  /// the sender signed.
  final Uint8List signed;
  final Uint8List signature;

  /// The message [bytes] hold, or null when they are not a version-3
  /// sender-key message with a ciphertext and a signature.
  static SenderKeyMessage? parse(Uint8List bytes) {
    if (bytes.length < 1 + senderKeySignatureLength) return null;
    if (bytes[0] >> 4 != signalVersion) return null;
    final signatureStart = bytes.length - senderKeySignatureLength;
    final wire.SenderKeyMessage proto;
    try {
      proto = wire.SenderKeyMessage.fromBuffer(
        bytes.sublist(1, signatureStart),
      );
    } on InvalidProtocolBufferException {
      return null;
    }
    if (!proto.hasId() || !proto.hasIteration() || !proto.hasCiphertext()) {
      return null;
    }
    return SenderKeyMessage._(
      proto.id,
      proto.iteration,
      Uint8List.fromList(proto.ciphertext),
      Uint8List.sublistView(bytes, 0, signatureStart),
      Uint8List.sublistView(bytes, signatureStart),
    );
  }
}

/// A message's key before it is expanded: its place in the chain and the
/// HMAC that seeds it. Kept for messages skipped over.
final class SenderMessageSeed {
  const SenderMessageSeed(this.iteration, this.seed);

  final int iteration;

  /// 32 bytes.
  final Uint8List seed;

  /// The IV and AES key: HKDF of the seed, "WhisperGroup", 48 bytes.
  Future<({Uint8List iv, Uint8List cipherKey})> expand() async {
    final derived = await hkdfSha256(
      seed,
      salt: const [],
      info: 'WhisperGroup',
      length: 48,
    );
    return (
      iv: Uint8List.sublistView(derived, 0, 16),
      cipherKey: Uint8List.sublistView(derived, 16, 48),
    );
  }

  static SenderMessageSeed fromJson(JsonObject json) => SenderMessageSeed(
    json.integer('iteration'),
    json.value('seed').asBytes(32),
  );

  JsonObject toJson() =>
      JsonObject.of({'iteration': iteration, 'seed': base64.encode(seed)});
}

/// Where a sender's chain is: the next message's iteration and its chain
/// key.
final class SenderChainKey {
  const SenderChainKey(this.iteration, this.key);

  final int iteration;

  /// 32 bytes.
  final Uint8List key;

  /// HMAC(key, 0x01): the seed of message [iteration].
  Future<SenderMessageSeed> messageSeed() async =>
      SenderMessageSeed(iteration, await hmacSha256(key, const [0x01]));

  /// HMAC(key, 0x02): the chain key one message on.
  Future<SenderChainKey> next() async =>
      SenderChainKey(iteration + 1, await hmacSha256(key, const [0x02]));

  static SenderChainKey fromJson(JsonObject json) =>
      SenderChainKey(json.integer('iteration'), json.value('key').asBytes(32));

  JsonObject toJson() =>
      JsonObject.of({'iteration': iteration, 'key': base64.encode(key)});
}

/// One of a sender's keys, as this device holds it.
final class SenderKeyState {
  const SenderKeyState({
    required this.keyId,
    required this.firstIteration,
    required this.chain,
    required this.signingKey,
    required this.skipped,
  });

  final int keyId;

  /// Where the chain was when this device was given it: messages before it
  /// were never readable here.
  final int firstIteration;
  final SenderChainKey chain;

  /// 32 bytes.
  final Uint8List signingKey;

  /// Oldest first, at most [maxKeptMessageKeys].
  final List<SenderMessageSeed> skipped;

  static SenderKeyState fromJson(JsonObject json) {
    final skipped = json.objects('skipped');
    if (skipped.length > maxKeptMessageKeys) {
      throw JsonFieldException.at(
        json.path.named('skipped'),
        const WantedPhrase('at most $maxKeptMessageKeys'),
      );
    }
    return SenderKeyState(
      keyId: json.integer('keyId'),
      firstIteration: json.integer('firstIteration'),
      chain: SenderChainKey.fromJson(json.object('chain')),
      signingKey: json.value('signingKey').asBytes(32),
      skipped: List.unmodifiable(skipped.map(SenderMessageSeed.fromJson)),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'keyId': keyId,
    'firstIteration': firstIteration,
    'chain': chain.toJson(),
    'signingKey': base64.encode(signingKey),
    'skipped': [for (final seed in skipped) seed.toJson()],
  });
}

/// A group message decrypted, and the record to keep afterwards.
typedef GroupDecrypted = ({Uint8List plaintext, SenderKeyRecord record});

/// Everything this device holds of one sender's keys in one group.
final class SenderKeyRecord {
  const SenderKeyRecord._(this.states);

  static const SenderKeyRecord empty = SenderKeyRecord._([]);

  /// Newest first, at most [maxSenderKeys].
  final List<SenderKeyState> states;

  /// This record with [distribution]'s key at the front. A key it already
  /// holds under the same id and signing key keeps the place its chain has
  /// reached, as Rust libsignal's add_sender_key_state does: Go libsignal
  /// adds a second copy at the distribution's iteration, so a distribution
  /// delivered again (after a crash before the receipt) would wind the
  /// chain back and its skipped keys would be lost.
  SenderKeyRecord withDistribution(SenderKeyDistribution distribution) {
    SenderKeyState? existing;
    final others = <SenderKeyState>[];
    for (final state in states) {
      if (state.keyId != distribution.keyId) {
        others.add(state);
      } else if (existing == null &&
          _sameBytes(state.signingKey, distribution.signingKey)) {
        existing = state;
      }
    }
    final front =
        existing ??
        SenderKeyState(
          keyId: distribution.keyId,
          firstIteration: distribution.iteration,
          chain: SenderChainKey(distribution.iteration, distribution.chainKey),
          signingKey: distribution.signingKey,
          skipped: const [],
        );
    return SenderKeyRecord._(
      List.unmodifiable([front, ...others.take(maxSenderKeys - 1)]),
    );
  }

  /// Decrypts [message], or throws [SignalDecryptException]: noSenderKey
  /// without its key, badSignature, beforeSenderKey for a message sent
  /// before this device was given the key, duplicate, tooFarAhead or
  /// badCiphertext.
  Future<GroupDecrypted> decrypt(SenderKeyMessage message) async {
    final index = states.indexWhere((state) => state.keyId == message.keyId);
    if (index < 0) {
      throw SignalDecryptException(
        DecryptFailure.noSenderKey,
        'key id ${message.keyId}',
      );
    }
    final state = states[index];
    if (!await xeddsaVerify(
      state.signingKey,
      message.signed,
      message.signature,
    )) {
      throw const SignalDecryptException(DecryptFailure.badSignature);
    }
    final (stepped, seed) = await _seedFor(state, message.iteration);
    final keys = await seed.expand();
    final List<int> plaintext;
    try {
      plaintext = await _aesCbc.decrypt(
        SecretBox(message.ciphertext, nonce: keys.iv, mac: Mac.empty),
        secretKey: SecretKey(keys.cipherKey),
      );
    } on SecretBoxPaddingError catch (error) {
      throw SignalDecryptException(DecryptFailure.badCiphertext, '$error');
    }
    return (
      plaintext: Uint8List.fromList(plaintext),
      record: SenderKeyRecord._(
        List.unmodifiable([...states]..[index] = stepped),
      ),
    );
  }

  /// GroupCipher.getSenderKey: the seed for [iteration], and the state
  /// without it.
  static Future<(SenderKeyState, SenderMessageSeed)> _seedFor(
    SenderKeyState state,
    int iteration,
  ) async {
    final chain = state.chain;
    if (iteration < chain.iteration) {
      final kept = state.skipped.indexWhere(
        (seed) => seed.iteration == iteration,
      );
      if (kept >= 0) {
        return (
          _withChain(state, chain, [...state.skipped]..removeAt(kept)),
          state.skipped[kept],
        );
      }
      throw SignalDecryptException(
        iteration < state.firstIteration
            ? DecryptFailure.beforeSenderKey
            : DecryptFailure.duplicate,
        'iteration $iteration, chain at ${chain.iteration}',
      );
    }
    if (iteration - chain.iteration > maxSkippedMessages) {
      throw SignalDecryptException(
        DecryptFailure.tooFarAhead,
        'iteration $iteration, chain at ${chain.iteration}',
      );
    }
    final skipped = [...state.skipped];
    var at = chain;
    while (at.iteration < iteration) {
      skipped.add(await at.messageSeed());
      at = await at.next();
    }
    final kept = skipped.length > maxKeptMessageKeys
        ? skipped.sublist(skipped.length - maxKeptMessageKeys)
        : skipped;
    return (_withChain(state, await at.next(), kept), await at.messageSeed());
  }

  static SenderKeyState _withChain(
    SenderKeyState state,
    SenderChainKey chain,
    List<SenderMessageSeed> skipped,
  ) => SenderKeyState(
    keyId: state.keyId,
    firstIteration: state.firstIteration,
    chain: chain,
    signingKey: state.signingKey,
    skipped: List.unmodifiable(skipped),
  );

  static SenderKeyRecord fromJson(JsonObject json) {
    final states = json.objects('states');
    if (states.length > maxSenderKeys) {
      throw JsonFieldException.at(
        json.path.named('states'),
        const WantedPhrase('at most $maxSenderKeys'),
      );
    }
    return SenderKeyRecord._(
      List.unmodifiable(states.map(SenderKeyState.fromJson)),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'states': [for (final state in states) state.toJson()],
  });
}

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
