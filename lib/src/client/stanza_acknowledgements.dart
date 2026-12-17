// The acks that tell the server a stanza arrived, so it stops sending it
// at each login. Ported from whatsmeow 19d6135 receipt.go (sendAck,
// handleReceipt).
import '../binary/node.dart';

/// The ack whatsmeow's sendAck writes for [stanza]: same class and id,
/// back to whoever sent it, with its participant, recipient and type.
/// A message's ack carries no type.
Node acknowledgementOf(Node stanza) {
  final attributes = stanza.attributes;
  return Node(
    'ack',
    attributes: {
      'class': TextValue(stanza.tag),
      'id': ?attributes['id'],
      'to': ?attributes['from'],
      'participant': ?attributes['participant'],
      'recipient': ?attributes['recipient'],
      // wire-ok: the stanza tag, read where the node arrives
      if (stanza.tag != 'message') 'type': ?attributes['type'],
    },
  );
}

/// The ack for [node] when it is a receipt this device can let go of now,
/// or null. A retry receipt asks for a message to be sent again, so it is
/// acked only once it has been answered.
Node? receiptAcknowledgement(Node node) {
  final attributes = node.attributes;
  // wire-ok: the stanza tag, read where the node arrives
  if (node.tag != 'receipt') return null;
  if (attributes['id'] == null || attributes['from'] == null) return null;
  if (attributes['type'] == const TextValue('retry')) return null;
  return acknowledgementOf(node);
}

/// The ack for [node] when it is a `<call>`, or null. whatsmeow's
/// handleCallEvent acks every one, whatever it carries. Nothing in a call
/// stanza is trusted or kept: any peer can write its attributes.
Node? callAcknowledgement(Node node) =>
    // wire-ok: the stanza tag, read where the node arrives
    node.tag == 'call' ? acknowledgementOf(node) : null;
