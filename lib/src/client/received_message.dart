// A message once it is decrypted: what the receiver of a client
// is handed, and must store before the client moves on.
import 'message_ids.dart';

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
  }) : phoneRequest = null;

  /// A message the account's phone sent from its own store, in answer to
  /// [request]. It was no part of a stanza, and the phone gives each
  /// address in one form.
  const ReceivedMessage.fromPhone({
    required MessageId request,
    required this.id,
    required this.chat,
    required this.sender,
    required this.fromThisAccount,
    required this.content,
    required this.sentAt,
  }) : phoneRequest = request,
       part = null,
       chatInOtherForm = null,
       senderInOtherForm = null;

  /// The request this answers, when the account's phone sent the message
  /// because this device could not read it: whatsmeow's
  /// UnavailableRequestID. Null for a message read here.
  final MessageId? phoneRequest;

  /// When the sender's device sent it, in UTC and to the second; null when
  /// the stanza, or the phone's copy, did not say.
  final DateTime? sentAt;

  /// [chat] in its other form (a LID for a phone number, or the other way
  /// round), when the stanza gave it. Never set for a group.
  final Jid? chatInOtherForm;

  /// [sender] in its other form, when the stanza gave it.
  final Jid? senderInOtherForm;

  /// The message's id. The same message can be handed over twice, after a
  /// crash between handing it over and saving the session: the receiver
  /// knows the second by its [id] and [part]. One that would not decrypt
  /// can come both from its sender, encrypted again, and from the account's
  /// phone, in either order: those share only the [id].
  final MessageId id;

  /// Where it was sent: the other person, a group, or for a message this
  /// account sent from another device, its recipient.
  final Jid chat;

  /// The device that encrypted it, or from the phone, its user.
  final Jid sender;

  /// Sent from one of this account's own devices.
  final bool fromThisAccount;

  /// Which `<enc>` of the stanza this was, counting from 0; null from the
  /// phone.
  final int? part;

  final ReceivedContent content;
}
