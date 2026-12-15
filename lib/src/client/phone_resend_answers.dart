// The account's phone's answer to a resend request: its own stored copy of
// the message, read into what a live message is handed over as. Ported from
// whatsmeow c9d56b9 message.go (handlePlaceholderResendResponse) and
// client.go (ParseWebMessage).
import 'package:protobuf/protobuf.dart';

import '../binary/jid.dart';
import '../pairing/account.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import '../proto/waWeb/WAWebProtobufsWeb.pb.dart';
import 'message_ids.dart';
import 'received_message.dart';

/// The answer to a resend request that [message] carries, or null when it
/// carries none. Only the account's phone may be believed, which the caller
/// checks: the answer says who sent the messages in it.
e2e.PeerDataOperationRequestResponseMessage? phoneResendAnswerIn(
  e2e.Message message,
) {
  final inner = message.deviceSentMessage.hasMessage()
      ? message.deviceSentMessage.message
      : message;
  final answer = inner.protocolMessage.peerDataOperationRequestResponseMessage;
  return answer.peerDataOperationRequestType ==
          e2e.PeerDataOperationRequestType.PLACEHOLDER_MESSAGE_RESEND
      ? answer
      : null;
}

/// The message in [result], one of the results in the phone's answer to
/// [request]. Throws a [FormatException] when it holds no readable message.
ReceivedMessage messageFromPhone(
  e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult result, {
  required MessageId request,
  required Account account,
}) {
  if (!result.hasPlaceholderMessageResendResponse()) {
    throw const FormatException('a result with no message');
  }
  final WebMessageInfo stored;
  try {
    stored = WebMessageInfo.fromBuffer(
      result.placeholderMessageResendResponse.webMessageInfoBytes,
    );
  } on InvalidProtocolBufferException catch (error) {
    throw FormatException('not a WebMessageInfo: ${error.message}');
  }
  final key = stored.key;
  final id =
      MessageId.parse(key.iD) ??
      (throw const FormatException('a message with no readable id'));
  // The phone may hold only a placeholder for it too.
  if (!stored.hasMessage()) throw FormatException('no content for $id');
  final chat =
      Jid.parse(key.remoteJID) ??
      (throw FormatException('no readable chat for $id'));
  final sender =
      _senderOf(stored, chat, account) ??
      (throw FormatException('no readable sender for $id'));
  return ReceivedMessage.fromPhone(
    request: request,
    id: id,
    chat: chat,
    sender: sender,
    fromThisAccount: key.fromMe,
    content: E2EContent(stored.message),
    sentAt: stored.hasMessageTimestamp()
        ? DateTime.fromMillisecondsSinceEpoch(
            stored.messageTimestamp.toInt() * 1000,
            isUtc: true,
          )
        : null,
  );
}

/// Who sent [stored]: this account, under the kind of address [chat] uses;
/// the other person in a direct chat; or the participant it names.
Jid? _senderOf(WebMessageInfo stored, Jid chat, Account account) {
  if (stored.key.fromMe) {
    if (stored.originalSelfAuthorUserJIDString.isNotEmpty) {
      return Jid.parse(stored.originalSelfAuthorUserJIDString);
    }
    return chat.server == JidServer.lid
        ? UserAtServerJid(account.lid.user, JidServer.lid)
        : UserAtServerJid(account.phoneNumberJid.user, JidServer.user);
  }
  if (chat.server == JidServer.user ||
      chat.server == JidServer.lid ||
      chat.server == JidServer.newsletter ||
      chat.server == JidServer.bot) {
    return chat;
  }
  return Jid.parse(
    stored.participant.isNotEmpty ? stored.participant : stored.key.participant,
  );
}
