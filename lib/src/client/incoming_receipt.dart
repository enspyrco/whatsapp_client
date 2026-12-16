// A receipt stanza as it arrives: which messages it is about, what
// happened to them, and on which device. Read from binary nodes here and
// nowhere else. Ported from whatsmeow c9d56b9 receipt.go (parseReceipt,
// handleGroupedReceipt) and types/presence.go (ReceiptType).
import 'message_ids.dart';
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

/// One device's receipt about one or more messages.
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

  /// The receipts [node] holds, one for each device reporting: several
  /// when a group's are sent together, else one. Empty when it is not a
  /// `<receipt>` with a well-formed id and a sender, is a retry receipt, or
  /// is of a kind not known here.
  static List<IncomingReceipt> parse(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'receipt') return const [];
    final from = _jid(node.attributes['from']);
    if (from == null) return const [];
    final participant = _jid(node.attributes['participant']);
    final inGroup =
        from.server == JidServer.group || from.server == JidServer.broadcast;
    if (inGroup && participant == null) return _grouped(node, from);
    final id = MessageId.parse(_text(node.attributes['id']) ?? '');
    final kind = ReceiptKind.parse(_text(node.attributes['type']) ?? '');
    if (id == null || kind == null) return const [];
    return [
      IncomingReceipt._(
        kind,
        List.unmodifiable([id, ..._listed(node)]),
        from,
        participant,
        _jid(node.attributes['recipient']),
        _at(node),
      ),
    ];
  }

  /// whatsmeow's handleGroupedReceipt: each `<participants>` is about one
  /// message, and each `<user>` in it is one device's receipt, of the
  /// stanza's kind unless it names its own. A user with no JID, no time or
  /// a kind not known here is left out.
  static List<IncomingReceipt> _grouped(Node node, Jid group) {
    final receipts = <IncomingReceipt>[];
    for (final participants in node.children) {
      // wire-ok: the child tag, read where the node arrives
      if (participants.tag != 'participants') continue;
      final id = MessageId.parse(
        _text(participants.attributes['key']) ??
            _text(participants.attributes['message_id']) ??
            '',
      );
      if (id == null) continue;
      for (final user in participants.children) {
        // wire-ok: the child tag, read where the node arrives
        if (user.tag != 'user') continue;
        final device = _jid(user.attributes['jid']);
        final at = _at(user);
        // wire-ok: the user's type, read where the node arrives
        final kind = ReceiptKind.parse(switch (_text(user.attributes['type'])) {
          null || '' || 'delivery' => _text(node.attributes['type']) ?? '',
          final own => own,
        });
        if (device == null || at == null || kind == null) continue;
        receipts.add(
          IncomingReceipt._(
            kind,
            List.unmodifiable([id]),
            group,
            device,
            _jid(node.attributes['recipient']),
            at,
          ),
        );
      }
    }
    return receipts;
  }

  /// The time in [node]'s `t`, or null when it has none.
  static DateTime? _at(Node node) =>
      switch (int.tryParse(_text(node.attributes['t']) ?? '')) {
        final seconds? => DateTime.fromMillisecondsSinceEpoch(
          seconds * 1000,
          isUtc: true,
        ),
        null => null,
      };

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
