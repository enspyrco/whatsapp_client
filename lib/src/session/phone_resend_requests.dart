// The peer message that asks this account's phone to send a message this
// device could not read, and the stanza it travels in. Ported from
// whatsmeow c9d56b9 send.go (BuildUnavailableMessageRequest,
// BuildMessageKey, SendPeerMessage, preparePeerMessageNode).
import 'message_ids.dart';

import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/account.dart';
import '../proto/waCommon/WACommon.pb.dart' as common;
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import 'incoming_message.dart';

/// The device a peer message is encrypted to: the account's phone, device
/// 0 of its LID, as whatsmeow looks the LID up for its own phone number.
DeviceJid accountPhone(Account account) =>
    DeviceJid(account.lid.user, JidDomain.lid, 0);

/// The protocol message asking the account's phone to send [message]
/// again: a PLACEHOLDER_MESSAGE_RESEND request naming its key.
e2e.Message phoneResendRequest(IncomingMessage message, Account account) =>
    e2e.Message(
      protocolMessage: e2e.ProtocolMessage(
        type: e2e.ProtocolMessage_Type.PEER_DATA_OPERATION_REQUEST_MESSAGE,
        peerDataOperationRequestMessage: e2e.PeerDataOperationRequestMessage(
          peerDataOperationRequestType:
              e2e.PeerDataOperationRequestType.PLACEHOLDER_MESSAGE_RESEND,
          placeholderMessageResendRequest: [
            e2e.PeerDataOperationRequestMessage_PlaceholderMessageResendRequest(
              messageKey: messageKeyOf(message, account),
            ),
          ],
        ),
      ),
    );

/// whatsmeow's BuildMessageKey for [message]: its chat without a device,
/// and, when someone else sent it, not from this account, with the sender
/// named as participant in a group.
common.MessageKey messageKeyOf(IncomingMessage message, Account account) {
  final chat = message.chat;
  final sender = message.sender;
  final key = common.MessageKey(
    remoteJID: UserAtServerJid(chat.user, chat.server).toString(),
    fromMe: true,
    iD: message.id.value,
  );
  final ours =
      sender.user == account.phoneNumberJid.user ||
      sender.user == account.lid.user;
  if (!ours) {
    key.fromMe = false;
    if (chat.server != JidServer.user &&
        chat.server != JidServer.lid &&
        chat.server != JidServer.messenger) {
      key.participant = UserAtServerJid(sender.user, sender.server).toString();
    }
  }
  return key;
}

/// The `<message category="peer">` carrying [ciphertext], encrypted to
/// the account's phone, addressed to the account's phone number with no
/// device. A pre-key message brings [account]'s signed device identity,
/// as a direct message's does.
Node peerMessageStanza({
  required MessageId id,
  required Uint8List ciphertext,
  required bool isPreKeyMessage,
  required Account account,
}) => Node(
  'message',
  attributes: {
    'id': TextValue(id.value),
    'type': const TextValue('text'),
    'category': const TextValue('peer'),
    'to': JidValue(
      UserAtServerJid(account.phoneNumberJid.user, JidServer.user),
    ),
  },
  content: ChildrenContent([
    Node('meta', attributes: {'appdata': const TextValue('default')}),
    Node(
      'enc',
      attributes: {
        'v': const TextValue('2'),
        'type': TextValue(isPreKeyMessage ? 'pkmsg' : 'msg'),
      },
      content: BytesContent(ciphertext),
    ),
    if (isPreKeyMessage)
      Node(
        'device-identity',
        content: BytesContent(account.signedDeviceIdentity.writeToBuffer()),
      ),
  ]),
);
