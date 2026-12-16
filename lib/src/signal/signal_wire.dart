// Signal's two direct-message formats as they travel in an <enc>: a
// version byte, a protobuf, and (for a SignalMessage) an 8-byte MAC. Read
// from bytes and written to them here and nowhere else. Ported from
// go.mau.fi/libsignal v0.2.3 serialize/ProtoBufferSerializer.go and
// protocol/.
import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import '../proto/WhisperTextProtocol.pb.dart' as wire;
import 'one_time_pre_keys.dart';

/// The only Signal message version this device reads: libsignal's
/// CurrentVersion. Version 2 left the identity keys out of the MAC.
const int signalVersion = 3;

/// libsignal's type byte in front of a Curve25519 public key.
const int djbKeyType = 0x05;

/// A SignalMessage's MAC: the first 8 bytes of an HMAC-SHA256.
const int signalMacLength = 8;

/// A message inside a session: the sender's current ratchet key, where it
/// is in that chain, and the ciphertext.
final class SignalMessage {
  const SignalMessage._(
    this.ratchetKey,
    this.counter,
    this.previousCounter,
    this.ciphertext,
    this.macInput,
    this.mac,
  );

  /// The sender's ratchet public key, 32 bytes.
  final Uint8List ratchetKey;

  /// This message's index in the sender's chain for [ratchetKey].
  final int counter;
  final int previousCounter;

  /// AES-256-CBC with PKCS#7 padding.
  final Uint8List ciphertext;

  /// What the MAC covers: every byte before it, version byte included.
  final Uint8List macInput;
  final Uint8List mac;

  /// The message [bytes] hold, or null when they are not a version-3
  /// SignalMessage with a ratchet key and a ciphertext.
  static SignalMessage? parse(Uint8List bytes) {
    if (bytes.length < 1 + signalMacLength) return null;
    if (bytes[0] >> 4 != signalVersion) return null;
    final macStart = bytes.length - signalMacLength;
    final wire.SignalMessage proto;
    try {
      proto = wire.SignalMessage.fromBuffer(bytes.sublist(1, macStart));
    } on InvalidProtocolBufferException {
      return null;
    }
    if (!proto.hasRatchetKey() || !proto.hasCiphertext()) return null;
    final ratchetKey = publicKeyFromWire(proto.ratchetKey);
    if (ratchetKey == null) return null;
    return SignalMessage._(
      ratchetKey,
      proto.counter,
      proto.previousCounter,
      Uint8List.fromList(proto.ciphertext),
      Uint8List.sublistView(bytes, 0, macStart),
      Uint8List.sublistView(bytes, macStart),
    );
  }
}

/// A message that also starts a session: which of this device's pre-keys
/// the sender used, the sender's identity and base key, and the first
/// [SignalMessage].
final class PreKeySignalMessage {
  const PreKeySignalMessage._(
    this.registrationId,
    this.preKeyId,
    this.signedPreKeyId,
    this.baseKey,
    this.identityKey,
    this.message,
  );

  final int registrationId;

  /// The one-time pre-key the sender took, or null when it used the
  /// signed pre-key alone.
  final PreKeyId? preKeyId;
  final int signedPreKeyId;

  /// The sender's ephemeral key for this session, 32 bytes; it also names
  /// the session.
  final Uint8List baseKey;

  /// The sender's identity public key, 32 bytes.
  final Uint8List identityKey;
  final SignalMessage message;

  /// Whether [bytes] are a pre-key message that mixes in a Kyber
  /// (post-quantum, PQXDH) key. This device does not read those: its root
  /// key would come out wrong, and every MAC would then fail.
  static bool usesKyber(Uint8List bytes) {
    if (bytes.length < 2) return false;
    try {
      final proto = wire.PreKeySignalMessage.fromBuffer(bytes.sublist(1));
      return proto.hasKyberPreKeyId() || proto.hasKyberCiphertext();
    } on InvalidProtocolBufferException {
      return false;
    }
  }

  /// The message [bytes] hold, or null when they are not a version-3
  /// PreKeySignalMessage with a base key, an identity key and a message,
  /// and no Kyber key ([usesKyber]).
  static PreKeySignalMessage? parse(Uint8List bytes) {
    if (bytes.length < 2) return null;
    if (bytes[0] >> 4 != signalVersion) return null;
    final wire.PreKeySignalMessage proto;
    try {
      proto = wire.PreKeySignalMessage.fromBuffer(bytes.sublist(1));
    } on InvalidProtocolBufferException {
      return null;
    }
    if (!proto.hasBaseKey() || !proto.hasIdentityKey() || !proto.hasMessage()) {
      return null;
    }
    if (proto.hasKyberPreKeyId() || proto.hasKyberCiphertext()) return null;
    final baseKey = publicKeyFromWire(proto.baseKey);
    final identityKey = publicKeyFromWire(proto.identityKey);
    final message = SignalMessage.parse(Uint8List.fromList(proto.message));
    if (baseKey == null || identityKey == null || message == null) {
      return null;
    }
    // libsignal reads a pre-key id of 0 as none.
    final PreKeyId? preKeyId;
    if (proto.preKeyId == 0) {
      preKeyId = null;
    } else {
      preKeyId = PreKeyId.parse(proto.preKeyId);
      if (preKeyId == null) return null;
    }
    return PreKeySignalMessage._(
      proto.registrationId,
      preKeyId,
      proto.signedPreKeyId,
      baseKey,
      identityKey,
      message,
    );
  }
}

/// The 32-byte key in libsignal's 33-byte form, or null when it is not one.
Uint8List? publicKeyFromWire(List<int> bytes) =>
    bytes.length == 33 && bytes[0] == djbKeyType
    ? Uint8List.fromList(bytes.sublist(1))
    : null;

/// [key] in libsignal's 33-byte form: the type byte, then the key.
Uint8List publicKeyToWire(List<int> key) =>
    Uint8List.fromList([djbKeyType, ...key]);

/// The version byte: libsignal writes the version as its decimal digit,
/// which for 3 happens to equal (3 << 4) | 3.
const int signalVersionByte = (signalVersion << 4) | signalVersion;

/// A SignalMessage up to its MAC, which covers these bytes; all keys are
/// 32 bytes.
Uint8List signalMessageBeforeMac({
  required Uint8List ratchetKey,
  required int counter,
  required int previousCounter,
  required Uint8List ciphertext,
}) {
  final proto = wire.SignalMessage()
    ..ratchetKey = publicKeyToWire(ratchetKey)
    ..counter = counter
    ..previousCounter = previousCounter
    ..ciphertext = ciphertext;
  return Uint8List.fromList([signalVersionByte, ...proto.writeToBuffer()]);
}

/// A PreKeySignalMessage around the complete SignalMessage [message].
Uint8List preKeySignalMessageBytes({
  required int registrationId,
  required PreKeyId? preKeyId,
  required int signedPreKeyId,
  required Uint8List baseKey,
  required Uint8List identityKey,
  required Uint8List message,
}) {
  final proto = wire.PreKeySignalMessage()
    ..baseKey = publicKeyToWire(baseKey)
    ..identityKey = publicKeyToWire(identityKey)
    ..message = message
    ..registrationId = registrationId
    ..signedPreKeyId = signedPreKeyId;
  if (preKeyId != null) proto.preKeyId = preKeyId.value;
  return Uint8List.fromList([signalVersionByte, ...proto.writeToBuffer()]);
}
