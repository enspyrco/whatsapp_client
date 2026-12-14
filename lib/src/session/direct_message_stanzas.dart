// The <message> stanza that sends a direct message: one encrypted part per
// device of the other person and of this account, and the plaintext each
// of them gets. Written to binary nodes here and nowhere else. Ported from
// whatsmeow 19d6135 send.go (SendMessage, sendDM, prepareMessageNode,
// marshalMessage, encryptMessageForDevices, getMessageContent).
import '../entries/message_id.dart';

import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/linked_account.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;

/// A device a direct message is encrypted to.
typedef DirectMessageRecipient = ({
  DeviceJid device,

  /// One of this account's own other devices, which gets the message
  /// wrapped as a deviceSentMessage so it knows where it went.
  bool ownDevice,
});

/// [devices], those of the other person and of this account as usync
/// listed them, in the same order, without this device: whatsmeow's
/// encryptMessageForDevices loop.
List<DirectMessageRecipient> directMessageRecipients(
  Iterable<DeviceJid> devices,
  LinkedAccount account,
) {
  final phoneNumber = account.phoneNumberJid;
  final lid = account.lid;
  return [
    for (final device in devices)
      if (device != phoneNumber && device != lid)
        (
          device: device,
          ownDevice: device.user == phoneNumber.user || device.user == lid.user,
        ),
  ];
}

/// The two plaintexts of a text sent to [chat], before padding: the
/// message the other person's devices get, and the deviceSentMessage this
/// account's other devices get.
({Uint8List theirs, Uint8List ours}) directTextPlaintexts(
  String text,
  UserAtServerJid chat,
) {
  final message = e2e.Message(conversation: text);
  final sent = e2e.Message(
    deviceSentMessage: e2e.DeviceSentMessage(
      destinationJID: chat.toString(),
      message: message,
    ),
  );
  return (theirs: message.writeToBuffer(), ours: sent.writeToBuffer());
}

/// One device's `<enc>`: the Signal ciphertext of its padded plaintext.
typedef DirectMessagePart = ({
  DeviceJid device,
  Uint8List ciphertext,
  bool isPreKeyMessage,
});

/// The `<message>` that sends text [id] to [chat], a LID, as [parts].
///
/// When any part is a pre-key message, the stanza carries [account]'s
/// signed device identity, so the device starting the session can check
/// that the account vouches for this device. [phoneNumber] is the
/// person's phone number, when the message was addressed to it and sent
/// to their LID instead.
Node directTextMessageStanza({
  required MessageId id,
  required UserAtServerJid chat,
  required List<DirectMessagePart> parts,
  required LinkedAccount account,
  UserAtServerJid? phoneNumber,
}) {
  if (chat.server != JidServer.lid) {
    throw ArgumentError.value(chat, 'chat', 'is not a LID');
  }
  if (phoneNumber != null && phoneNumber.server != JidServer.user) {
    throw ArgumentError.value(phoneNumber, 'phoneNumber', 'is not a number');
  }
  return Node(
    'message',
    attributes: {
      'id': TextValue(id.value),
      'type': const TextValue('text'),
      'to': JidValue(chat),
      'peer_recipient_pn': ?_jidValue(phoneNumber),
    },
    content: ChildrenContent([
      Node(
        'participants',
        content: ChildrenContent([
          for (final part in parts)
            Node(
              'to',
              attributes: {'jid': JidValue(part.device.addressed)},
              content: ChildrenContent([
                Node(
                  'enc',
                  attributes: {
                    'v': const TextValue('2'),
                    'type': TextValue(part.isPreKeyMessage ? 'pkmsg' : 'msg'),
                  },
                  content: BytesContent(part.ciphertext),
                ),
              ]),
            ),
        ]),
      ),
      if (parts.any((part) => part.isPreKeyMessage))
        Node(
          'device-identity',
          content: BytesContent(account.signedDeviceIdentity.writeToBuffer()),
        ),
    ]),
  );
}

JidValue? _jidValue(Jid? jid) => jid == null ? null : JidValue(jid);
