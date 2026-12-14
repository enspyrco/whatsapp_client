// The server's ack for a message this device sent: `<ack class="message">`
// under the message's id. Read from binary nodes here and nowhere else.
// Ported from whatsmeow 19d6135 send.go (SendMessage, after waitResponse).
import '../entries/message_id.dart';
import '../binary/node.dart';

/// What the server said about a sent message.
typedef MessageSendAck = ({
  MessageId id,

  /// When the server took it, from `t`, or null when it gave none.
  DateTime? at,

  /// The server's error code, or null when it took the message.
  int? error,

  /// The participant list hash the server expected, or null when it gave
  /// none. One that differs from the sent hash means some devices were
  /// left out.
  String? phash,
});

/// The ack in [node], or null when [node] is not a message ack with a well-formed
/// id.
MessageSendAck? messageSendAckOf(Node node) {
  // wire-ok: the stanza tag, read where the node arrives
  if (node.tag != 'ack') return null;
  if (node.attributes['class'] != const TextValue('message')) return null;
  final id = MessageId.parse(_text(node, 'id') ?? '');
  if (id == null) return null;
  final seconds = int.tryParse(_text(node, 't') ?? '');
  final error = int.tryParse(_text(node, 'error') ?? '');
  return (
    id: id,
    at: seconds == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true),
    // whatsmeow reads error with ag.Int, where 0 is no error.
    error: error == 0 ? null : error,
    phash: _text(node, 'phash'),
  );
}

String? _text(Node node, String attribute) =>
    switch (node.attributes[attribute]) {
      TextValue(:final text) => text,
      JidValue() || null => null,
    };
