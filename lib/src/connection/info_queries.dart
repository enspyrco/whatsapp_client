// Requests to the server that expect one reply: an iq stanza goes out with
// an id, and the iq that comes back with the same id answers it. Ported
// from whatsmeow 19d6135 request.go.
import 'dart:async';
import 'dart:math';

import '../binary/node.dart';
import '../pairing/pairing_stanzas.dart';

/// How long the server has to answer, as whatsmeow's defaultRequestTimeout.
const Duration infoQueryTimeout = Duration(seconds: 75);

/// What an iq asks for: whatsmeow's infoQueryType.
enum InfoQueryType {
  get('get'),
  set('set');

  const InfoQueryType(this.wire);

  final String wire;
}

/// The namespace an iq belongs to, its `xmlns` attribute.
enum InfoQueryNamespace {
  encrypt('encrypt'),
  passive('passive'),
  userSync('usync'),
  keepAlive('w:p');

  const InfoQueryNamespace(this.wire);

  final String wire;
}

/// The server answered an iq with `type="error"`.
final class InfoQueryError implements Exception {
  const InfoQueryError(this.reply);

  final Node reply;

  /// The `code` of its `<error>` child, when it has one.
  String? get code => switch (reply.child('error')?.attributes['code']) {
    TextValue(:final text) => text,
    JidValue() || null => null,
  };

  @override
  String toString() => 'the server refused the request: $reply';
}

/// The server did not answer within [infoQueryTimeout].
final class InfoQueryTimedOut implements Exception {
  const InfoQueryTimedOut(this.id);

  final IqId id;

  @override
  String toString() => 'no answer to iq $id';
}

/// The connection ended before the server answered.
final class InfoQueryUnanswered implements Exception {
  const InfoQueryUnanswered(this.id);

  final IqId id;

  @override
  String toString() => 'the connection ended before iq $id was answered';
}

/// Sends iq requests through [send] and matches the replies fed to
/// [takeReply] to them.
final class InfoQueries {
  InfoQueries(this._send, {Random? random, this.timeout = infoQueryTimeout})
    : _prefix = _idPrefix(random ?? Random.secure());

  /// Writes a node and gives back its frame number on the connection.
  final Future<int> Function(Node node) _send;
  final Duration timeout;

  /// whatsmeow's uniqueID: two random bytes, so this connection's ids don't
  /// collide with another client's.
  final String _prefix;
  int _counter = 0;
  final Map<IqId, Completer<Node>> _waiting = {};

  static String _idPrefix(Random random) =>
      '${random.nextInt(256)}.${random.nextInt(256)}-';

  /// The id the next request gets.
  IqId nextId() => IqId('$_prefix${++_counter}');

  /// Sends an iq of [type] in [namespace] to the server, and gives back the
  /// server's `type="result"` reply. Throws [InfoQueryError] on an error
  /// reply, [InfoQueryTimedOut] when none comes, and [InfoQueryUnanswered]
  /// when [abandonAll] runs first.
  Future<Node> request(
    InfoQueryNamespace namespace,
    InfoQueryType type, {
    List<Node> children = const [],
    IqId? id,
  }) async => (await requestNumbered(
    namespace,
    type,
    children: children,
    id: id,
  )).reply;

  /// [request], also giving back the frame number the request was written
  /// as: once its reply comes, the server has read every frame before it.
  Future<({int frame, Node reply})> requestNumbered(
    InfoQueryNamespace namespace,
    InfoQueryType type, {
    List<Node> children = const [],
    IqId? id,
  }) async {
    final requestId = id ?? nextId();
    final reply = Completer<Node>();
    _waiting[requestId] = reply;
    try {
      final frame = await _send(
        infoQuery(requestId, namespace, type, children: children),
      );
      final answer = await reply.future.timeout(
        timeout,
        onTimeout: () => throw InfoQueryTimedOut(requestId),
      );
      // takeReply only passes on type result or error.
      if (answer.attributes['type'] != _result) throw InfoQueryError(answer);
      return (frame: frame, reply: answer);
    } finally {
      _waiting.remove(requestId);
    }
  }

  /// Hands [node] to the request it answers, and says whether it was one.
  /// Every node read from the connection goes through here first.
  bool takeReply(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'iq') return false;
    final kind = node.attributes['type'];
    if (kind != _result && kind != _error) {
      return false;
    }
    final id = switch (node.attributes['id']) {
      TextValue(:final text) => IqId(text),
      JidValue() || null => null,
    };
    final waiting = _waiting.remove(id);
    if (waiting == null) return false;
    waiting.complete(node);
    return true;
  }

  /// Fails every request still waiting: the connection has ended.
  void abandonAll() {
    for (final MapEntry(key: id, value: waiting) in _waiting.entries) {
      waiting.completeError(InfoQueryUnanswered(id));
    }
    _waiting.clear();
  }
}

const _result = TextValue('result');
const _error = TextValue('error');

/// The iq stanza whatsmeow's sendIQ writes, to the server.
Node infoQuery(
  IqId id,
  InfoQueryNamespace namespace,
  InfoQueryType type, {
  List<Node> children = const [],
}) => Node(
  'iq',
  attributes: {
    'id': TextValue(id.wire),
    'xmlns': TextValue(namespace.wire),
    'type': TextValue(type.wire),
    'to': const JidValue(serverJid),
  },
  content: children.isEmpty ? null : ChildrenContent(children),
);
