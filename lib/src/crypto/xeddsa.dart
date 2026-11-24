import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import '../signal/key_agreement.dart';

/// Signal's XEdDSA over Curve25519: signatures made and checked with an
/// X25519 (Montgomery) key, as WhatsApp's certificates and prekeys use.
///
/// Verifying maps the Montgomery u to the Edwards y the same key has, takes
/// the Edwards sign bit from the signature's top bit, and runs plain Ed25519.
/// Signing needs no Edwards arithmetic of its own: an [IdentityKeyPair] is an
/// Ed25519 seed, whose clamped scalar is also its X25519 private key, so an
/// Ed25519 signature with the public point's sign bit put into byte 63 is a
/// valid XEdDSA signature.
final _ed25519 = Ed25519();
final _x25519 = X25519();

final BigInt _p = (BigInt.one << 255) - BigInt.from(19);

/// Checks [signature] over [message] against the X25519 [publicKey].
Future<bool> xeddsaVerify(
  Uint8List publicKey,
  List<int> message,
  Uint8List signature,
) async {
  if (publicKey.length != 32 || signature.length != 64) return false;
  final edwards = _montgomeryToEdwards(publicKey);
  if (edwards == null) return false;
  edwards[31] |= signature[63] & 0x80;
  final ed25519Signature = Uint8List.fromList(signature);
  ed25519Signature[63] &= 0x7f;
  return _ed25519.verify(
    message,
    signature: Signature(
      ed25519Signature,
      publicKey: SimplePublicKey(edwards, type: KeyPairType.ed25519),
    ),
  );
}

/// y = (u − 1) / (u + 1) mod p, little-endian, sign bit clear; null when u
/// is not a canonical field element or u + 1 has no inverse.
Uint8List? _montgomeryToEdwards(Uint8List montgomery) {
  final masked = Uint8List.fromList(montgomery);
  masked[31] &= 0x7f;
  final u = _fromLittleEndian(masked);
  if (u >= _p) return null;
  final denominator = (u + BigInt.one) % _p;
  if (denominator == BigInt.zero) return null;
  final y = ((u - BigInt.one) * denominator.modInverse(_p)) % _p;
  return _toLittleEndian(y);
}

BigInt _fromLittleEndian(Uint8List bytes) {
  var value = BigInt.zero;
  for (var i = bytes.length - 1; i >= 0; i--) {
    value = (value << 8) | BigInt.from(bytes[i]);
  }
  return value;
}

Uint8List _toLittleEndian(BigInt value) {
  final bytes = Uint8List(32);
  var rest = value;
  final byteMask = BigInt.from(0xff);
  for (var i = 0; i < 32; i++) {
    bytes[i] = (rest & byteMask).toInt();
    rest >>= 8;
  }
  return bytes;
}

/// A long-lived Curve25519 key that both agrees secrets (X25519) and signs
/// (XEdDSA). Built from a 32-byte seed; see the library comment for why.
final class IdentityKeyPair implements KeyAgreement {
  IdentityKeyPair._(this.seed, this.publicKey, this._edwardsSignBit, this._ed);

  /// The 32 bytes the whole key derives from; this is what gets stored.
  final Uint8List seed;

  /// The X25519 public key, as WhatsApp sends it.
  @override
  final Uint8List publicKey;

  final int _edwardsSignBit;
  final SimpleKeyPair _ed;

  /// Rebuilds the key from its stored [seed].
  static Future<IdentityKeyPair> fromSeed(List<int> seed) async {
    if (seed.length != 32) {
      throw ArgumentError.value(seed.length, 'seed.length', 'must be 32');
    }
    final ed = await _ed25519.newKeyPairFromSeed(seed);
    final x = await _x25519.newKeyPairFromSeed(await _clampedScalar(seed));
    final edPublic = (await ed.extractPublicKey()).bytes;
    return IdentityKeyPair._(
      Uint8List.fromList(seed),
      Uint8List.fromList((await x.extractPublicKey()).bytes),
      edPublic[31] & 0x80,
      ed,
    );
  }

  /// A fresh key from a secure random seed.
  static Future<IdentityKeyPair> generate() async =>
      fromSeed(SecretKeyData.random(length: 32).bytes);

  /// An XEdDSA signature of [message], checkable with [xeddsaVerify].
  Future<Uint8List> sign(List<int> message) async {
    final signature = await _ed25519.sign(message, keyPair: _ed);
    final bytes = Uint8List.fromList(signature.bytes);
    bytes[63] |= _edwardsSignBit;
    return bytes;
  }

  @override
  Future<Uint8List> agree(List<int> theirPublicKey) async {
    final x = await _x25519.newKeyPairFromSeed(await _clampedScalar(seed));
    final secret = await _x25519.sharedSecretKey(
      keyPair: x,
      remotePublicKey: SimplePublicKey(
        theirPublicKey,
        type: KeyPairType.x25519,
      ),
    );
    return Uint8List.fromList(await secret.extractBytes());
  }

  /// The Ed25519 secret scalar: the first half of SHA-512(seed), clamped.
  static Future<List<int>> _clampedScalar(List<int> seed) async {
    final hash = await Sha512().hash(seed);
    final scalar = Uint8List.fromList(hash.bytes.sublist(0, 32));
    scalar[0] &= 248;
    scalar[31] &= 127;
    scalar[31] |= 64;
    return scalar;
  }
}
