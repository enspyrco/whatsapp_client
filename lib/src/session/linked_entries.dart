// What a received message becomes for a reader: a LinkedEntry, or the
// reason it is none. Wrappers are
// taken off as whatsmeow c9d56b9 events.go UnwrapRaw does.
import '../entries/linked_entry.dart';
import '../entries/whatsapp_jid.dart';

import '../binary/jid.dart';
import '../pairing/linked_account.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;
import 'received_message.dart';

/// What [linkedEntryOf] made of one received part.
sealed class LinkedEntryWriting {
  const LinkedEntryWriting();
}

/// The part is [entry].
final class EntryWritten extends LinkedEntryWriting {
  const EntryWritten(this.entry);

  final LinkedMessage entry;
}

/// The part holds nothing a person sees: a sender key, a protocol message,
/// or context alone.
final class NoEntry extends LinkedEntryWriting {
  const NoEntry();
}

/// The part is something a person sees, but no entry can be written for it
/// yet, for [why].
final class EntryNotWritten extends LinkedEntryWriting {
  const EntryNotWritten(this.why);

  final String why;
}

/// [message] as an entry, read for [account]: whether it mentions the
/// account, and whether a reply quotes one of the account's own messages.
LinkedEntryWriting linkedEntryOf(
  ReceivedMessage message,
  LinkedAccount account,
) {
  final e2e.Message carried;
  switch (message.content) {
    case E2EContent(:final message):
      carried = _unwrapped(message);
    case ArmadilloContent():
      return const EntryNotWritten('an Armadillo payload, not read yet');
  }
  final (content, context) = _contentOf(carried);
  if (content == null) {
    return _seenByNoOne(carried)
        ? const NoEntry()
        : EntryNotWritten('content not read yet: ${_kinds(carried)}');
  }
  final sentAt = message.sentAt;
  if (sentAt == null) return const EntryNotWritten('the stanza has no t');
  final chat = _chat(message.chat, message.chatInOtherForm);
  if (chat == null) {
    return EntryNotWritten('no LID or group for the chat ${message.chat}');
  }
  final id = LinkedMessageId.parse(message.id);
  if (id == null) return EntryNotWritten('a malformed id ${message.id}');
  final sender = _sender(message.sender, message.senderInOtherForm);
  if (sender == null) {
    return EntryNotWritten('no LID or phone number for ${message.sender}');
  }
  final ownUsers = {account.lid.user, account.phoneNumberJid.user};
  final LinkedReply? replyTo;
  switch (_replyTo(context, ownUsers)) {
    case _Reply(:final reply):
      replyTo = reply;
    case _NoReply():
      replyTo = null;
    case _BadReply(:final why):
      return EntryNotWritten(why);
  }
  return EntryWritten(
    LinkedMessage(
      chat: chat,
      id: id,
      sender: sender,
      sentAt: sentAt,
      fromThisAccount: message.fromThisAccount,
      content: content,
      mentionsThisAccount:
          context != null &&
          context.mentionedJID.any(
            (jid) => ownUsers.contains(_person(jid)?.user),
          ),
      replyTo: replyTo,
    ),
  );
}

/// [message] with its wrappers taken off, in UnwrapRaw's order: a copy from
/// this account's own device, a bot invocation, a disappearing message, a
/// view-once message, a spoiler, a bot's forward, a group mention, a
/// sticker, a document with a caption. An edit stays wrapped, since an
/// entry has no way to say it replaces an earlier one.
e2e.Message _unwrapped(e2e.Message message) {
  var m = message;
  if (m.deviceSentMessage.hasMessage()) m = m.deviceSentMessage.message;
  // Each step reads the message the step before it left.
  for (final wrapperOf in <e2e.FutureProofMessage Function(e2e.Message)>[
    (m) => m.botInvokeMessage,
    (m) => m.ephemeralMessage,
    (m) => m.viewOnceMessage,
    (m) => m.viewOnceMessageV2,
    (m) => m.viewOnceMessageV2Extension,
    (m) => m.spoilerMessage,
    (m) => m.botForwardedMessage,
    (m) => m.groupMentionedMessage,
    (m) => m.audioStickerMessage,
    (m) => m.lottieStickerMessage,
    (m) => m.documentWithCaptionMessage,
  ]) {
    final wrapper = wrapperOf(m);
    if (wrapper.hasMessage()) m = wrapper.message;
  }
  return m;
}

/// The content of [m] a reader is given, and the context it carries, or
/// null content when [m] holds none of the kinds read so far.
(LinkedMessageContent?, e2e.ContextInfo?) _contentOf(e2e.Message m) {
  if (m.hasConversation()) return (LinkedText(m.conversation), null);
  if (m.hasExtendedTextMessage()) {
    final text = m.extendedTextMessage;
    return (
      LinkedText(text.text),
      text.hasContextInfo() ? text.contextInfo : null,
    );
  }
  for (final poll in [
    m.pollCreationMessage,
    m.pollCreationMessageV2,
    m.pollCreationMessageV3,
    m.pollCreationMessageV5,
    m.pollCreationMessageV6,
  ]) {
    if (!poll.hasName()) continue;
    return (
      LinkedPoll(
        question: poll.name,
        options: [for (final option in poll.options) option.optionName],
        selectableCount: poll.selectableOptionsCount,
      ),
      poll.hasContextInfo() ? poll.contextInfo : null,
    );
  }
  return (null, null);
}

/// Whether [m] holds only what no person sees.
bool _seenByNoOne(e2e.Message m) =>
    (m.deepCopy()
          ..clearSenderKeyDistributionMessage()
          ..clearProtocolMessage()
          ..clearMessageContextInfo())
        .writeToBuffer()
        .isEmpty;

/// The names of the fields [m] has, for a reason.
String _kinds(e2e.Message m) => [
  for (final field in m.info_.byIndex)
    if (m.hasField(field.tagNumber)) field.name,
].join(', ');

/// [chat] as a reader's chat: a group, or a person by LID.
LinkedChat? _chat(Jid chat, Jid? inOtherForm) {
  for (final jid in [chat, ?inOtherForm]) {
    if (_address(jid) case final address?) {
      if (LinkedChat.of(address) case final linked?) return linked;
    }
  }
  return null;
}

LinkedSender? _sender(Jid sender, Jid? inOtherForm) {
  final forms = [
    ?_address(sender),
    ?(inOtherForm == null ? null : _address(inOtherForm)),
  ];
  WhatsAppJid? on(WhatsAppJidServer server) {
    for (final form in forms) {
      if (form.server == server) return form;
    }
    return null;
  }

  return LinkedSender.of(
    lid: on(WhatsAppJidServer.lid),
    phoneNumber: on(WhatsAppJidServer.phoneNumber),
  );
}

/// [jid] without its device, as a reader's address; a hosted address is
/// the person's own.
WhatsAppJid? _address(Jid jid) {
  final server = switch (jid.server) {
    JidServer.hosted => JidServer.user,
    JidServer.hostedLid => JidServer.lid,
    final other => other,
  };
  return WhatsAppJid.parse('${jid.user}@${server.wire}');
}

/// A person's address as context info writes it, `user@server` or
/// `user:device@server`, without the device.
WhatsAppJid? _person(String jid) {
  final at = jid.indexOf('@');
  if (at < 0) return null;
  final colon = jid.indexOf(':');
  final user = colon >= 0 && colon < at
      ? jid.substring(0, colon)
      : jid.substring(0, at);
  return WhatsAppJid.parse('$user${jid.substring(at)}');
}

sealed class _ReplyReading {
  const _ReplyReading();
}

final class _Reply extends _ReplyReading {
  const _Reply(this.reply);

  final LinkedReply reply;
}

final class _NoReply extends _ReplyReading {
  const _NoReply();
}

final class _BadReply extends _ReplyReading {
  const _BadReply(this.why);

  final String why;
}

/// What [context] quotes, when it quotes a message: its id, its author,
/// whether the author is this account (one of [ownUsers]), and its text.
_ReplyReading _replyTo(e2e.ContextInfo? context, Set<String> ownUsers) {
  if (context == null || !context.hasStanzaID()) return const _NoReply();
  final id = LinkedMessageId.parse(context.stanzaID);
  if (id == null) return _BadReply('a malformed quoted id ${context.stanzaID}');
  final author = _person(context.participant);
  final sender = switch (author?.server) {
    WhatsAppJidServer.lid => LinkedSender.of(lid: author),
    WhatsAppJidServer.phoneNumber => LinkedSender.of(phoneNumber: author),
    WhatsAppJidServer.group || null => null,
  };
  if (author == null || sender == null) {
    return _BadReply('no author for the quoted ${context.stanzaID}');
  }
  final quoted = context.quotedMessage;
  final preview = quoted.hasConversation()
      ? quoted.conversation
      : quoted.hasExtendedTextMessage()
      ? quoted.extendedTextMessage.text
      : null;
  return _Reply(
    LinkedReply(
      id: id,
      author: sender,
      fromThisAccount: ownUsers.contains(author.user),
      preview: preview,
    ),
  );
}
