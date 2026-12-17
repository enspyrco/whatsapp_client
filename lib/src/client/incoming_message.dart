// An encrypted message stanza as it arrives: who sent it, and each
// encrypted copy it carries. Read from binary nodes here and nowhere else.
// Ported from whatsmeow 19d6135 message.go (parseMessageInfo,
// decryptMessages).
import 'message_ids.dart';

import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';

/// How an `<enc>` child was encrypted.
enum EncryptionKind {
  /// A Signal message that also starts a session: the sender took one of
  /// this device's pre-keys.
  preKeyMessage('pkmsg'),

  /// A Signal message inside a session that already exists.
  message('msg'),

  /// A group message under the sender's sender key.
  senderKeyMessage('skmsg');

  const EncryptionKind(this.wire);

  final String wire;

  static EncryptionKind? parse(String wire) {
    for (final kind in values) {
      if (kind.wire == wire) return kind;
    }
    return null;
  }
}

/// Why the sender's device sent this one no ciphertext at all, from the
/// `type` of an `<unavailable>` child: whatsmeow's UnavailableType.
enum UnavailableKind {
  /// A view-once message, which is never copied to a linked device.
  viewOnce('view_once'),

  /// The sender's device dropped this device's copy.
  senderDrop('sender_drop'),

  /// No type, or one whatsmeow does not name.
  other(null);

  const UnavailableKind(this.wire);

  final String? wire;

  /// Whether the account's phone is asked to send the message: not for a
  /// view-once message or a dropped copy, as whatsmeow skips them.
  bool get askPhone => switch (this) {
    viewOnce || senderDrop => false,
    other => true,
  };

  static UnavailableKind parse(String? wire) {
    for (final kind in values) {
      if (wire != null && kind.wire == wire) return kind;
    }
    return other;
  }
}

/// One `<enc>` child: its kind, the plaintext format version `v`, and the
/// ciphertext.
final class EncryptedPart {
  const EncryptedPart(
    this.kind,
    this.version,
    this.ciphertext, {
    this.keepsSession = true,
  });

  final EncryptionKind kind;

  /// 2 is a padded waE2E.Message; 3 is an unpadded Armadillo payload.
  final int version;
  final Uint8List ciphertext;

  /// False for a pre-key message marked `state="false"`: decrypt it, but
  /// keep no session from it (whatsmeow's sessionlessSignalStore).
  final bool keepsSession;
}

/// The stanzas that carry an encrypted message, which whatsmeow reads
/// alike: `<status>` brings status posts and `<appdata>` some app data.
enum MessageStanza {
  message('message'),
  status('status'),
  appdata('appdata');

  const MessageStanza(this.wire);

  final String wire;

  static MessageStanza? parse(String tag) {
    for (final stanza in values) {
      if (stanza.wire == tag) return stanza;
    }
    return null;
  }
}

/// A `<message>`, `<status>` or `<appdata>` stanza.
final class IncomingMessage {
  const IncomingMessage._(
    this.stanza,
    this.node,
    this.id,
    this.from,
    this.participant,
    this.parts,
    this.unknownParts, {
    required this.recipient,
    required this.fromPeer,
    required this.peerMessageType,
    required this.sentAt,
    required this.senderInOtherForm,
    required this.recipientInOtherForm,
    required this.retryCount,
    required this.unavailable,
  });

  /// Set when the stanza has an `<unavailable>` child and no `<enc>`: the
  /// sender's device sent this one nothing to decrypt.
  final UnavailableKind? unavailable;

  /// Which try this is, when a sender answering a retry receipt wrote it
  /// as its one `<enc>`'s `count`; 0 otherwise. Other children, such as
  /// the `<device-identity>` a pre-key message carries, don't count.
  final int retryCount;

  /// The chat, when [from] is this account's own device sending to it.
  final Jid? recipient;

  /// When the sender's device sent it, from `t` in seconds, in UTC; null
  /// when the stanza has no `t` or it is not a whole number.
  final DateTime? sentAt;

  /// The [sender]'s address in its other form, when the stanza gives it:
  /// their phone number for a LID sender, their LID for a phone number
  /// sender (`participant_pn` or `participant_lid` in a group,
  /// `sender_pn` or `sender_lid` otherwise).
  final Jid? senderInOtherForm;

  /// The [recipient]'s address in its other form, when the stanza gives
  /// it (`peer_recipient_pn` or `peer_recipient_lid`).
  final Jid? recipientInOtherForm;

  /// `category="peer"`: sent between this account's own devices.
  final bool fromPeer;

  /// `type="peer_msg"`, which changes the receipt's type.
  final bool peerMessageType;

  final MessageStanza stanza;
  final Node node;
  final MessageId id;

  /// The chat: the sender's device for a direct message, the group for a
  /// group message.
  final Jid from;

  /// In a group, the device that sent it; null in a direct message.
  final Jid? participant;

  /// The `<enc>` children whose kind and version this device reads.
  final List<EncryptedPart> parts;

  /// How many `<enc>` children it skipped: an unknown kind, no version, or
  /// no bytes.
  final int unknownParts;

  /// The device that encrypted it: [participant] in a group, else [from].
  Jid get sender => participant ?? from;

  /// Where it was sent: the group, the [recipient] of a copy from this
  /// account's own device, or else the sender.
  Jid get chat => recipient ?? from;

  /// [chat]'s address in its other form, when the stanza gives it. A group
  /// has only one form.
  Jid? get chatInOtherForm => switch ((recipient, participant)) {
    (_?, _) => recipientInOtherForm,
    (null, _?) => null,
    (null, null) => senderInOtherForm,
  };

  /// The message [node] is, or null when it is not one of the
  /// [MessageStanza]s with a well-formed id and a sender.
  static IncomingMessage? parse(Node node) {
    final stanza = MessageStanza.parse(node.tag);
    if (stanza == null) return null;
    final id = switch (node.attributes['id']) {
      TextValue(:final text) => MessageId.parse(text),
      JidValue() || null => null,
    };
    final from = _jid(node.attributes['from']);
    if (id == null || from == null) return null;
    final parts = <EncryptedPart>[];
    var unknown = 0;
    for (final child in node.children) {
      // wire-ok: the child tag, read where the node arrives
      if (child.tag != 'enc') continue;
      final part = _part(child);
      if (part == null) {
        unknown++;
      } else {
        parts.add(part);
      }
    }
    final participant = _jid(node.attributes['participant']);
    final sender = participant ?? from;
    final senderIsLid = sender.server == JidServer.lid;
    final recipient = _jid(node.attributes['recipient']);
    final seconds = int.tryParse(_text(node.attributes['t']) ?? '');
    // wire-ok: the child tag, read where the node arrives
    final encs = [...node.children.where((c) => c.tag == 'enc')];
    final retryCount = switch (encs) {
      [final only] => int.tryParse(_text(only.attributes['count']) ?? '') ?? 0,
      _ => 0,
    };
    // wire-ok: the child tag, read where the node arrives
    final unavailableNode = node.children.where((c) => c.tag == 'unavailable');
    final unavailable = encs.isEmpty && unavailableNode.isNotEmpty
        ? UnavailableKind.parse(
            // wire-ok: the attribute name, read where the node arrives
            _text(unavailableNode.first.attributes['type']),
          )
        : null;
    // wire-ok: attribute names, read where the node arrives
    final senderOtherName = switch ((participant != null, senderIsLid)) {
      (true, true) => 'participant_pn',
      (true, false) => 'participant_lid',
      (false, true) => 'sender_pn',
      (false, false) => 'sender_lid',
    };
    return IncomingMessage._(
      stanza,
      node,
      id,
      from,
      participant,
      List.unmodifiable(parts),
      unknown,
      sentAt: seconds == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true),
      senderInOtherForm: _jid(node.attributes[senderOtherName]),
      recipientInOtherForm: recipient == null
          ? null
          : _jid(
              node.attributes[recipient.server == JidServer.lid
                  // wire-ok: attribute names, read where the node arrives
                  ? 'peer_recipient_pn'
                  : 'peer_recipient_lid'],
            ),
      recipient: recipient,
      // wire-ok: attribute values, read where the node arrives
      fromPeer: _text(node.attributes['category']) == 'peer',
      // wire-ok: attribute values, read where the node arrives
      peerMessageType: _text(node.attributes['type']) == 'peer_msg',
      retryCount: retryCount,
      unavailable: unavailable,
    );
  }

  static EncryptedPart? _part(Node enc) {
    final kind = switch (enc.attributes['type']) {
      TextValue(:final text) => EncryptionKind.parse(text),
      JidValue() || null => null,
    };
    final version = switch (enc.attributes['v']) {
      TextValue(:final text) => int.tryParse(text),
      JidValue() || null => null,
    };
    final bytes = switch (enc.content) {
      BytesContent(:final bytes) => bytes,
      ChildrenContent() || ValueContent() || null => null,
    };
    if (kind == null || version == null || bytes == null) return null;
    final stateless =
        kind == EncryptionKind.preKeyMessage &&
        // wire-ok: the attribute value, read where the node arrives
        _text(enc.attributes['state']) == 'false';
    return EncryptedPart(
      kind,
      version,
      Uint8List.fromList(bytes),
      keepsSession: !stateless,
    );
  }

  static String? _text(NodeValue? value) => switch (value) {
    TextValue(:final text) => text,
    JidValue() || null => null,
  };

  static Jid? _jid(NodeValue? value) => switch (value) {
    JidValue(:final jid) => jid,
    TextValue() || null => null,
  };
}
