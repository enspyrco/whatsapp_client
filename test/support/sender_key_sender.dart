// Another group member's sending side, for tests: an OwnSenderKey that
// moves itself on after each message.
import 'dart:typed_data';

import 'package:whatsapp_client/src/signal/own_sender_key.dart';

final class SenderKeySender {
  SenderKeySender._(this._key);

  OwnSenderKey _key;

  int get keyId => _key.keyId;

  /// A fresh key [keyId], its chain at iteration 0.
  static Future<SenderKeySender> start({int keyId = 1}) async {
    final fresh = (await OwnSenderKey.generate()).toJson();
    return SenderKeySender._(
      await OwnSenderKey.fromJson(fresh.withFields({'keyId': keyId})),
    );
  }

  /// The distribution message for where the chain is now.
  Uint8List distribution() => _key.distribution();

  /// [plaintext] as the next group message, signed; the chain moves on.
  Future<Uint8List> encrypt(List<int> plaintext) async {
    final sent = await _key.encrypt(plaintext);
    _key = sent.next;
    return sent.ciphertext;
  }
}
