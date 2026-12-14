// The id a sent message carries, which its ack and receipts come back
// under. Ported from whatsmeow 19d6135 send.go (Client.GenerateMessageID).
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../entries/message_id.dart';

/// `3EB0` and 18 capital hex digits: the first nine bytes of a SHA-256
/// over [now] in whole seconds (eight bytes, big-endian), [ownUser] (the
/// account's phone number) with `@c.us`, and 16 bytes from [random].
MessageId newMessageId({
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
  return MessageId.web(digest.bytes);
}
