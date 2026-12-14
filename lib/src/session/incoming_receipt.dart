// A receipt stanza as it arrives: which messages it is about, what
// happened to them, and on which device. Read from binary nodes here and
// nowhere else. Ported from whatsmeow 19d6135 receipt.go (parseReceipt)
// and types/presence.go (ReceiptType).
import '../entries/message_id.dart';
import '../binary/jid.dart';
import '../binary/node.dart';

/// What a receipt says happened. A retry receipt is not one of these: it
/// asks for a message to be sent again.
enum ReceiptKind {
  /// The message reached the device; nobody need have seen it. A receipt
  /// with no `type`.
  delivered(''),

  /// This account's own device received a message this account sent.
  sender('sender'),

  /// The person opened the chat and saw the message.
  read('read'),

  /// This account read a message on another of its devices, with read
  /// receipts turned off.
  readSelf('read-self'),

  /// A view-once message was opened.
  played('played'),

  /// This account opened a view-once message on another of its devices,
  /// with read receipts turned off.
  playedSelf('played-self'),

  /// The device received the message while not in use.
  inactive('inactive'),
  serverError('server-error'),
  peerMessage('peer_msg'),
  historySync('hist_sync');

  const ReceiptKind(this.wire);

  final String wire;

  static ReceiptKind? parse(String wire) {
    for (final kind in values) {
      if (kind.wire == wire) return kind;
    }
    return null;
  }
}

/// A `<receipt>` stanza about one or more messages.
final class IncomingReceipt {
  const IncomingReceipt._(
    this.kind,
    this.messageIds,
    this.from,
    this.participant,
    this.recipient,
    this.at,
  );

  final ReceiptKind kind;

  /// The `id`, then each `<list><item id>`, in the order sent.
  final List<MessageId> messageIds;

  /// The chat: the device that sent it for a direct chat, the group in a
  /// group.
  final Jid from;

  /// In a group, the device that sent it.
  final Jid? participant;

  /// When this account's own device reports on a message it received, the
  /// chat the message came from.
  final Jid? recipient;

  /// The `t` attribute, when it has one.
  final DateTime? at;

  /// The device the receipt came from.
  Jid get device => participant ?? from;

  /// The receipt [node] is, or null when it is not a `<receipt>` with a
  /// well-formed id and a sender, is a retry receipt, is of a kind not
  /// known here, or is a grouped receipt (a group's `<participants>`
  /// with no `participant`).
  static IncomingReceipt? parse(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'receipt') return null;
    final id = MessageId.parse(_text(node.attributes['id']) ?? '');
    final from = _jid(node.attributes['from']);
    final kind = ReceiptKind.parse(_text(node.attributes['type']) ?? '');
    if (id == null || from == null || kind == null) return null;
    final participant = _jid(node.attributes['participant']);
    // wire-ok: the child tag, read where the node arrives
    if (node.children.any((child) => child.tag == 'participants') &&
        participant == null) {
      return null;
    }
    final seconds = int.tryParse(_text(node.attributes['t']) ?? '');
    return IncomingReceipt._(
      kind,
      List.unmodifiable([id, ..._listed(node)]),
      from,
      participant,
      _jid(node.attributes['recipient']),
      seconds == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true),
    );
  }

  /// The ids in a `<list>` that is the receipt's only child, as whatsmeow
  /// reads them.
  static Iterable<MessageId> _listed(Node node) sync* {
    final children = node.children;
    // wire-ok: the child tags, read where the node arrives
    if (children.length != 1 || children.single.tag != 'list') return;
    for (final item in children.single.children) {
      // wire-ok: the child tag, read where the node arrives
      if (item.tag != 'item') continue;
      if (MessageId.parse(_text(item.attributes['id']) ?? '') case final id?) {
        yield id;
      }
    }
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
