// A message once it is decrypted: what the receiver of a linked session
// is handed, and must store before the session moves on.
import '../entries/message_id.dart';

import 'dart:typed_data';

import '../binary/jid.dart';
import '../proto/waE2E/WAWebProtobufsE2E.pb.dart' as e2e;

/// What a decrypted part holds.
sealed class ReceivedContent {
  const ReceivedContent();
}

/// Version 2: a waE2E.Message.
final class E2EContent extends ReceivedContent {
  const E2EContent(this.message);

  final e2e.Message message;
}

/// Version 3: an Armadillo payload, not read yet.
final class ArmadilloContent extends ReceivedContent {
  const ArmadilloContent(this.payload);

  final Uint8List payload;
}

final class ReceivedMessage {
  const ReceivedMessage({
    required this.id,
    required this.chat,
    required this.sender,
    required this.fromThisAccount,
    required this.part,
    required this.content,
    required this.sentAt,
    required this.chatInOtherForm,
    required this.senderInOtherForm,
  });

  /// When the sender's device sent it, from the stanza's `t`, in UTC and to
  /// the second; null when the stanza had no readable `t`.
  final DateTime? sentAt;

  /// [chat] in its other form (a LID for a phone number, or the other way
  /// round), when the stanza gave it. Never set for a group.
  final Jid? chatInOtherForm;

  /// [sender] in its other form, when the stanza gave it.
  final Jid? senderInOtherForm;

  /// The stanza's id. The same message can be handed over twice, after a
  /// crash between handing it over and saving the session: the receiver
  /// tells the two apart by [id] and [part].
  final MessageId id;

  /// Where it was sent: the other person, a group, or for a message this
  /// account sent from another device, its recipient.
  final Jid chat;

  /// The device that encrypted it.
  final Jid sender;

  /// Sent from one of this account's own devices.
  final bool fromThisAccount;

  /// Which `<enc>` of the stanza this was, counting from 0.
  final int part;

  final ReceivedContent content;
}
