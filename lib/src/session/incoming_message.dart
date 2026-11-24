// An encrypted message stanza as it arrives: who sent it, and each
// encrypted copy it carries. Read from binary nodes here and nowhere else.
// Ported from whatsmeow 19d6135 message.go (parseMessageInfo,
// decryptMessages).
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

/// One `<enc>` child: its kind, the plaintext format version `v`, and the
/// ciphertext.
final class EncryptedPart {
  const EncryptedPart(this.kind, this.version, this.ciphertext);

  final EncryptionKind kind;

  /// 2 is a padded waE2E.Message; 3 is an unpadded Armadillo payload.
  final int version;
  final Uint8List ciphertext;
}

/// A `<message>` stanza.
final class IncomingMessage {
  const IncomingMessage._(
    this.node,
    this.id,
    this.from,
    this.participant,
    this.parts,
    this.unknownParts,
  );

  final Node node;
  final String id;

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

  /// The message [node] is, or null when it is not a `<message>` with an
  /// id and a sender.
  static IncomingMessage? parse(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'message') return null;
    final id = switch (node.attributes['id']) {
      TextValue(:final text) => text,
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
    return IncomingMessage._(
      node,
      id,
      from,
      _jid(node.attributes['participant']),
      List.unmodifiable(parts),
      unknown,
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
    return EncryptedPart(kind, version, Uint8List.fromList(bytes));
  }

  static Jid? _jid(NodeValue? value) => switch (value) {
    JidValue(:final jid) => jid,
    TextValue() || null => null,
  };
}
