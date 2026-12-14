// A message's id, and the id a sent message carries, which its ack and
// receipts come back under. Ported from whatsmeow 19d6135 send.go (Client.GenerateMessageID).
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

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

/// A message's id within its chat, as the stanza's `id` carries it, such
/// as `3EB0C127D4A5B2F1A8E9`. Only [parse] and [web] make one.
final class MessageId {
  const MessageId._(this.value);

  /// What WhatsApp Web starts its message ids with: whatsmeow's
  /// WebMessageIDPrefix.
  static const webPrefix = '3EB0';

  /// `3EB0` and the first nine of [bytes] as capital hex: an id as
  /// WhatsApp Web makes them. Fewer bytes give a shorter id, still valid.
  factory MessageId.web(List<int> bytes) => MessageId._(
    webPrefix +
        [
          for (final byte in bytes.take(9))
            (byte & 0xff).toRadixString(16).padLeft(2, '0'),
        ].join().toUpperCase(),
  );

  final String value;

  /// [s] as a message id; null unless it is 1 to 128 letters, digits, or
  /// `.`, `_`, `:` and `-`.
  static MessageId? parse(String s) => _id.hasMatch(s) ? MessageId._(s) : null;

  static final _id = RegExp(r'^[A-Za-z0-9._:-]{1,128}$');

  @override
  bool operator ==(Object other) => other is MessageId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
