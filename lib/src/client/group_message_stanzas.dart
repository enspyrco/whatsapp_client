// The <message> stanza that sends a text to a group: the text encrypted
// once with this device's sender key, and that key encrypted to each
// member's device. Written to binary nodes here and nowhere else. Ported
// from whatsmeow c9d56b9 send.go (sendGroup, prepareMessageNode).
import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/account.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import 'direct_message_stanzas.dart';
import 'message_ids.dart';
import 'user_sync_stanzas.dart';

/// [devices] without those Meta hosts for a business, which whatsmeow
/// leaves out of groups.
List<DeviceJid> groupDevices(Iterable<DeviceJid> devices) => [
  for (final device in devices)
    if (device.domain != JidDomain.hosted &&
        device.domain != JidDomain.hostedLid)
      device,
];

/// A text as every member reads it, before padding.
Uint8List groupTextPlaintext(String text) =>
    e2e.Message(conversation: text).writeToBuffer();

/// What each member's device is sent directly, before padding: the sender
/// key [distribution] for [group].
Uint8List senderKeyPlaintext(UserAtServerJid group, Uint8List distribution) =>
    e2e.Message(
      senderKeyDistributionMessage: senderKeyDistributionIn(
        group,
        distribution,
      ),
    ).writeToBuffer();

/// The part of a message that hands over the sender key [distribution] for
/// [group].
e2e.SenderKeyDistributionMessage senderKeyDistributionIn(
  UserAtServerJid group,
  Uint8List distribution,
) => e2e.SenderKeyDistributionMessage(
  groupID: group.toString(),
  axolotlSenderKeyDistributionMessage: distribution,
);

/// The `<message>` that sends text [id] to [group], whose members are
/// addressed by LID. [keyParts] hand the sender key to each device and
/// [ciphertext] is the text under it. [devices] are all the members'
/// devices, this one among them, whether or not each could be encrypted
/// to: the server checks their hash against its own list.
Node groupTextMessageStanza({
  required MessageId id,
  required UserAtServerJid group,
  required List<DirectMessagePart> keyParts,
  required Uint8List ciphertext,
  required Iterable<DeviceJid> devices,
  required Account account,
}) => Node(
  'message',
  attributes: {
    'id': TextValue(id.value),
    'type': const TextValue('text'),
    'to': JidValue(group),
    'addressing_mode': const TextValue('lid'),
    'phash': TextValue(participantListHash(devices)),
  },
  content: ChildrenContent([
    ...deviceParts(keyParts, account),
    Node(
      'enc',
      attributes: const {'v': TextValue('2'), 'type': TextValue('skmsg')},
      content: BytesContent(ciphertext),
    ),
  ]),
);
