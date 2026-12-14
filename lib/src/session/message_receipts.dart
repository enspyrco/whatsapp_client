// The stanzas that tell the server a message arrived, written to binary
// nodes here and nowhere else. Receiving one is what lets the server
// delete the message. Ported from whatsmeow 19d6135 receipt.go
// (buildBaseReceipt, sendMessageReceipt, sendAck) and message.go
// (SendProtocolMessageReceipt), and retry.go (sendRetryReceipt).
import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/linked_account.dart';
import 'incoming_message.dart';

enum ReceiptType {
  /// This account's own device sent it: whatsmeow's ReceiptTypeSender.
  sender('sender'),

  /// Sent between this account's devices as a peer message.
  peerMessage('peer_msg'),

  /// Someone else sent it and this device is not showing it to anyone.
  inactive('inactive');

  const ReceiptType(this.wire);

  final String wire;
}

/// Why a message is refused with a negative ack: whatsmeow's Nack codes.
enum NackReason {
  invalidProtobuf(491);

  const NackReason(this.code);

  final int code;
}

/// Whether [account] sent [message] from one of its own devices.
bool fromThisAccount(IncomingMessage message, LinkedAccount account) {
  final user = message.sender.user;
  return user == account.lid.user || user == account.phoneNumberJid.user;
}

/// The receipt that says [message] was delivered to this device.
Node deliveryReceipt(IncomingMessage message, LinkedAccount account) {
  final type = fromThisAccount(message, account)
      ? (message.peerMessageType ? ReceiptType.peerMessage : ReceiptType.sender)
      : ReceiptType.inactive;
  return Node(
    'receipt',
    attributes: {..._base(message), 'type': TextValue(type.wire)},
  );
}

/// The extra receipt a protocol message between this account's devices
/// gets, addressed to the account itself.
Node peerProtocolReceipt(IncomingMessage message, LinkedAccount account) =>
    Node(
      'receipt',
      attributes: {
        'id': TextValue(message.id.value),
        'type': TextValue(ReceiptType.peerMessage.wire),
        'to': JidValue(
          UserAtServerJid(account.phoneNumberJid.user, JidServer.user),
        ),
      },
    );

/// whatsmeow sends no retry receipt once a message has had this many
/// tries; the message is acked unread and the server drops it.
const int retryReceiptLimit = 5;

/// The receipt that asks [message]'s sender to encrypt it again: try
/// [count], from this device's [registrationId], with [keys] for a new
/// Signal session when there are any. whatsmeow 19d6135 retry.go,
/// sendRetryReceipt.
Node retryReceipt(
  IncomingMessage message,
  LinkedAccount account, {
  required int count,
  required int registrationId,
  Node? keys,
}) {
  final registration = ByteData(4)..setUint32(0, registrationId);
  return Node(
    'receipt',
    attributes: {
      ..._base(message),
      'type': const TextValue('retry'),
      if (message.peerMessageType && fromThisAccount(message, account))
        'category': const TextValue('peer'),
    },
    content: ChildrenContent([
      Node(
        'retry',
        attributes: {
          'count': TextValue('$count'),
          'id': TextValue(message.id.value),
          't': ?message.node.attributes['t'],
          'v': const TextValue('1'),
        },
      ),
      Node(
        'registration',
        content: BytesContent(registration.buffer.asUint8List()),
      ),
      ?keys,
    ]),
  );
}

/// A negative ack: the server keeps no copy for a retry.
Node negativeAck(IncomingMessage message, NackReason reason) => Node(
  'ack',
  attributes: {
    'class': const TextValue('message'),
    'id': TextValue(message.id.value),
    'to': JidValue(message.from),
    if (message.participant case final participant?)
      'participant': JidValue(participant),
    if (message.recipient case final recipient?)
      'recipient': JidValue(recipient),
    'error': TextValue('${reason.code}'),
  },
);

Map<String, NodeValue> _base(IncomingMessage message) => {
  'id': TextValue(message.id.value),
  'to': JidValue(message.from),
  if (message.recipient case final recipient?) 'recipient': JidValue(recipient),
  if (message.participant case final participant?)
    'participant': JidValue(participant),
};
