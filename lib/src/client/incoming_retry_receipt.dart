// The receipt a device sends when it could not decrypt a message of ours,
// and the <message> that sends it again to that device alone. Read from
// and written to binary nodes here and nowhere else. Ported from whatsmeow
// c9d56b9 retry.go (handleRetryReceipt).
import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/account.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import 'direct_message_stanzas.dart';
import 'group_message_stanzas.dart';
import 'message_ids.dart';
import 'pre_key_bundle_stanzas.dart';

/// whatsmeow answers a device's first nine requests for one message and
/// drops the rest.
const int resendLimit = 10;

/// Whether [node] is a receipt asking for a message again, one that can be
/// acknowledged.
bool isRetryReceipt(Node node) =>
    // wire-ok: the stanza tag, read where the node arrives
    node.tag == 'receipt' &&
    node.attributes['type'] == const TextValue('retry') &&
    node.attributes['id'] != null &&
    node.attributes['from'] != null;

/// A request from [device] for the message [id] again.
final class IncomingRetryReceipt {
  const IncomingRetryReceipt._(
    this.node,
    this.id,
    this.device,
    this.chat,
    this.count,
    this.sentAt,
  );

  final Node node;
  final MessageId id;
  final DeviceJid device;

  /// The group, or the person [device] belongs to.
  final UserAtServerJid chat;

  /// Which try this is, from 1.
  final int count;

  /// When the message was sent, in whole seconds, as the receipt says.
  final int sentAt;

  bool get inGroup => chat.server == JidServer.group;

  /// The bundle to start a new Signal session with [device] from, or null
  /// when the receipt carries no keys.
  Future<FetchedPreKeyBundle>? get bundle =>
      node.child('keys') == null ? null : preKeyBundleIn(device, node);

  /// The request in [node], or null when it names no message, device, try
  /// or time.
  static IncomingRetryReceipt? parse(Node node) {
    if (!isRetryReceipt(node)) return null;
    final retry = node.child('retry')?.attributes;
    final id = MessageId.parse(_text(retry?['id']) ?? '');
    final count = int.tryParse(_text(retry?['count']) ?? '');
    final sentAt = int.tryParse(_text(retry?['t']) ?? '');
    final from = node.attributes['from'];
    final device = deviceIn(node.attributes['participant'] ?? from);
    if (id == null || count == null || sentAt == null || device == null) {
      return null;
    }
    return switch (from) {
      JidValue(:final jid) => IncomingRetryReceipt._(
        node,
        id,
        device,
        UserAtServerJid(jid.user, jid.server),
        count,
        sentAt,
      ),
      TextValue() || null => null,
    };
  }

  static String? _text(NodeValue? value) => switch (value) {
    TextValue(:final text) => text,
    JidValue() || null => null,
  };
}

/// What the device behind a retry receipt is sent, before padding:
/// [plaintext], the message as [chat] was sent it. In a group it brings
/// the sender key along, as [distribution]; to this account's own device
/// ([ownDevice]) it is wrapped as a deviceSentMessage.
Uint8List resendPlaintext(
  Uint8List plaintext, {
  required UserAtServerJid chat,
  required bool ownDevice,
  required Uint8List? distribution,
}) {
  final message = e2e.Message.fromBuffer(plaintext);
  if (chat.server == JidServer.group) {
    if (distribution != null) {
      message.senderKeyDistributionMessage = senderKeyDistributionIn(
        chat,
        distribution,
      );
    }
    return message.writeToBuffer();
  }
  if (!ownDevice) return plaintext;
  return e2e.Message(
    deviceSentMessage: e2e.DeviceSentMessage(
      destinationJID: chat.toString(),
      message: message,
    ),
  ).writeToBuffer();
}

/// The `<message>` that answers [receipt] with [ciphertext], a text
/// encrypted to the device that asked.
Node resendStanza(
  IncomingRetryReceipt receipt, {
  required Uint8List ciphertext,
  required bool isPreKeyMessage,
  required Account account,
}) {
  final asked = receipt.node.attributes;
  return Node(
    'message',
    attributes: {
      'to': ?asked['from'],
      'type': const TextValue('text'),
      'id': TextValue(receipt.id.value),
      't': TextValue('${receipt.sentAt}'),
      if (!receipt.inGroup) 'device_fanout': const TextValue('false'),
      'participant': ?asked['participant'],
      'recipient': ?asked['recipient'],
      'edit': ?asked['edit'],
    },
    content: ChildrenContent([
      Node(
        'enc',
        attributes: {
          'v': const TextValue('2'),
          'type': TextValue(isPreKeyMessage ? 'pkmsg' : 'msg'),
          'count': TextValue('${receipt.count}'),
        },
        content: BytesContent(ciphertext),
      ),
      if (isPreKeyMessage) deviceIdentity(account),
    ]),
  );
}
