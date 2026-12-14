/// The id a message carries within its chat.
library;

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
