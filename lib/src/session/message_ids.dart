// The id a sent message carries, which its ack and receipts come back
// under. Ported from whatsmeow 19d6135 send.go (Client.GenerateMessageID).
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// What WhatsApp Web starts its message ids with: WebMessageIDPrefix.
const String webMessageIdPrefix = '3EB0';

/// `3EB0` and 18 capital hex digits: the first nine bytes of a SHA-256
/// over [now] in whole seconds (eight bytes, big-endian), [ownUser] (the
/// account's phone number) with `@c.us`, and 16 bytes from [random].
String newMessageId({
  required DateTime now,
  required String ownUser,
  required Random random,
}) {
  final seconds = ByteData(8)..setInt64(0, now.millisecondsSinceEpoch ~/ 1000);
  final digest = sha256.convert([
    ...seconds.buffer.asUint8List(),
    ...'$ownUser@c.us'.codeUnits,
    for (var i = 0; i < 16; i++) random.nextInt(256),
  ]);
  final hex = [
    for (final byte in digest.bytes.sublist(0, 9))
      byte.toRadixString(16).padLeft(2, '0'),
  ].join();
  return '$webMessageIdPrefix${hex.toUpperCase()}';
}
