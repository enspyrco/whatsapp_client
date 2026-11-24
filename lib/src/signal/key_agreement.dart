// A private key the Signal ratchet agrees secrets with, whatever form it
// is stored in: the identity key is kept as an Ed25519 seed, the pre-keys
// and ratchet keys as raw X25519 private keys.
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

final _x25519 = X25519();

/// A Curve25519 key pair that can agree a shared secret with another
/// party's public key.
abstract interface class KeyAgreement {
  /// The 32-byte X25519 public key.
  Uint8List get publicKey;

  /// The X25519 shared secret with [theirPublicKey].
  Future<Uint8List> agree(List<int> theirPublicKey);
}

/// An X25519 key pair kept as its 32-byte private key.
final class X25519KeyPair implements KeyAgreement {
  X25519KeyPair._(this.privateKey, this.publicKey, this._keyPair);

  /// The bytes that get stored; X25519 clamps them when it uses them.
  final Uint8List privateKey;

  @override
  final Uint8List publicKey;

  final SimpleKeyPair _keyPair;

  static Future<X25519KeyPair> fromPrivateKey(List<int> privateKey) async {
    if (privateKey.length != 32) {
      throw ArgumentError.value(
        privateKey.length,
        'privateKey.length',
        '!= 32',
      );
    }
    return of(await _x25519.newKeyPairFromSeed(privateKey));
  }

  static Future<X25519KeyPair> of(SimpleKeyPair keyPair) async =>
      X25519KeyPair._(
        Uint8List.fromList(await keyPair.extractPrivateKeyBytes()),
        Uint8List.fromList((await keyPair.extractPublicKey()).bytes),
        keyPair,
      );

  static Future<X25519KeyPair> generate() async =>
      of(await _x25519.newKeyPair());

  @override
  Future<Uint8List> agree(List<int> theirPublicKey) async {
    final secret = await _x25519.sharedSecretKey(
      keyPair: _keyPair,
      remotePublicKey: SimplePublicKey(
        theirPublicKey,
        type: KeyPairType.x25519,
      ),
    );
    return Uint8List.fromList(await secret.extractBytes());
  }
}
