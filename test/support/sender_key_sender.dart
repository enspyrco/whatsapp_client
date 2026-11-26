// The sending side of one sender key, for tests: what go.mau.fi/libsignal
// v0.2.3 GroupSessionBuilder.Create and GroupCipher.Encrypt do.
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/proto/WhisperTextProtocol.pb.dart'
    as wire;
import 'package:is_whatsapp_linked_device/src/signal/sender_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_wire.dart';

final _aesCbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);

/// The version byte: current and minimum version 3.
const int _versionByte = signalVersion << 4 | signalVersion;

final class SenderKeySender {
  SenderKeySender._(this.keyId, this._signing, this._chain);

  final int keyId;
  final IdentityKeyPair _signing;
  SenderChainKey _chain;

  /// A fresh key [keyId], its chain at iteration 0.
  static Future<SenderKeySender> start({int keyId = 1}) async =>
      SenderKeySender._(
        keyId,
        await IdentityKeyPair.generate(),
        SenderChainKey(
          0,
          Uint8List.fromList(SecretKeyData.random(length: 32).bytes),
        ),
      );

  /// The distribution message for where the chain is now.
  Uint8List distribution() => Uint8List.fromList([
    _versionByte,
    ...(wire.SenderKeyDistributionMessage()
          ..id = keyId
          ..iteration = _chain.iteration
          ..chainKey = _chain.key
          ..signingKey = publicKeyToWire(_signing.publicKey))
        .writeToBuffer(),
  ]);

  /// [plaintext] as the next group message, signed; the chain moves on.
  Future<Uint8List> encrypt(List<int> plaintext) async {
    final keys = await (await _chain.messageSeed()).expand();
    final box = await _aesCbc.encrypt(
      plaintext,
      secretKey: SecretKey(keys.cipherKey),
      nonce: keys.iv,
    );
    final body = [
      _versionByte,
      ...(wire.SenderKeyMessage()
            ..id = keyId
            ..iteration = _chain.iteration
            ..ciphertext = box.cipherText)
          .writeToBuffer(),
    ];
    _chain = await _chain.next();
    return Uint8List.fromList([...body, ...await _signing.sign(body)]);
  }
}
