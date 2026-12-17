// The sending half of a group: this device's own sender key, the message
// that hands it to each member's device, and group messages encrypted and
// signed with it. sender_keys.dart is the receiving half. Ported from
// go.mau.fi/libsignal v0.2.3 groups/ (GroupSessionBuilder.go Create,
// GroupCipher.go Encrypt) and util/keyhelper/KeyHelper.go.
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';

import '../crypto/xeddsa.dart';
import '../proto/WhisperTextProtocol.pb.dart' as wire;
import 'json_bytes.dart';
import 'sender_keys.dart';
import 'signal_wire.dart';

final _aesCbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);

/// This device's sender key in one group, where its chain is now.
final class OwnSenderKey {
  const OwnSenderKey._(this.keyId, this._chain, this._signing);

  /// 32 bits, random, so a new key is never taken for an old one.
  final int keyId;
  final SenderChainKey _chain;
  final IdentityKeyPair _signing;

  /// A new key, its chain at message 0.
  static Future<OwnSenderKey> generate() async => OwnSenderKey._(
    Random.secure().nextInt(1 << 32),
    SenderChainKey(
      0,
      Uint8List.fromList(SecretKeyData.random(length: 32).bytes),
    ),
    await IdentityKeyPair.generate(),
  );

  /// The sender-key distribution message for where the chain is now: a
  /// device given it can read the next message and those after, and none
  /// before.
  Uint8List distribution() => Uint8List.fromList([
    signalVersionByte,
    ...(wire.SenderKeyDistributionMessage()
          ..id = keyId
          ..iteration = _chain.iteration
          ..chainKey = _chain.key
          ..signingKey = publicKeyToWire(_signing.publicKey))
        .writeToBuffer(),
  ]);

  /// [plaintext] as the next group message, signed, and the key to save
  /// before sending it: two messages under one place in the chain would
  /// share an AES key and IV.
  Future<({Uint8List ciphertext, OwnSenderKey next})> encrypt(
    List<int> plaintext,
  ) async {
    final keys = await (await _chain.messageSeed()).expand();
    final box = await _aesCbc.encrypt(
      plaintext,
      secretKey: SecretKey(keys.cipherKey),
      nonce: keys.iv,
    );
    final signed = [
      signalVersionByte,
      ...(wire.SenderKeyMessage()
            ..id = keyId
            ..iteration = _chain.iteration
            ..ciphertext = box.cipherText)
          .writeToBuffer(),
    ];
    return (
      ciphertext: Uint8List.fromList([
        ...signed,
        ...await _signing.sign(signed),
      ]),
      next: OwnSenderKey._(keyId, await _chain.next(), _signing),
    );
  }

  static Future<OwnSenderKey> fromJson(JsonObject json) async => OwnSenderKey._(
    json.integer('keyId'),
    SenderChainKey.fromJson(json.object('chain')),
    await IdentityKeyPair.fromSeed(json.value('signingSeed').asBytes(32)),
  );

  JsonObject toJson() => JsonObject.of({
    'keyId': keyId,
    'chain': _chain.toJson(),
    'signingSeed': base64.encode(_signing.seed),
  });
}
