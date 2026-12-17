// Differential test of the binary node codec against the reference client
// (Baileys), run through test/baileys_oracle/oracle.mjs under node.
//
// For each random node: both encoders give the same bytes; each decodes the
// other's; decoding then encoding gives back the same bytes.
//
// Baileys reads any string holding '@' as a JID, and has no FB_JID or
// INTEROP_JID encoder, so text values here never hold '@' and JIDs are only
// user@server and device JIDs. Attribute names are never integer-like
// ("401"), since a JS object would reorder them.
//
//   BAILEYS_WABINARY_DIR  the reference client's lib/WABinary (default: the
//                         copy pinned in test/baileys_oracle; install it with
//                         `npm ci --ignore-scripts` in that folder)
//   DIFFERENTIAL_SEED     replay one run
//   DIFFERENTIAL_NODES    how many random nodes (default 3000)
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/binary/token_tables.dart';
import 'package:test/test.dart';

final _wabinaryDir =
    Platform.environment['BAILEYS_WABINARY_DIR'] ??
    'test/baileys_oracle/node_modules/baileys/lib/WABinary';

Future<void> main() async {
  final missing = !File('$_wabinaryDir/encode.js').existsSync();
  final seed =
      int.tryParse(Platform.environment['DIFFERENTIAL_SEED'] ?? '') ??
      Random().nextInt(1 << 32);
  final count =
      int.tryParse(Platform.environment['DIFFERENTIAL_NODES'] ?? '') ?? 3000;

  group(
    'against Baileys',
    skip: missing ? 'no Baileys at $_wabinaryDir' : null,
    () {
      late _Oracle oracle;
      setUpAll(() async => oracle = await _Oracle.start());
      tearDownAll(() => oracle.close());

      test('the token tables are the same', () async {
        final [reply] = await oracle.ask([
          {'tables': true},
        ]);
        expect(reply.strings('single'), singleByteTokens);
        expect([
          for (final d in reply.list('double'))
            [for (final t in _strings(d)) t],
        ], doubleByteTokens);
      });

      test('random nodes (seed $seed, $count nodes)', () async {
        final generator = _NodeGenerator(Random(seed));
        final nodes = [
          for (var i = 0; i < count; i++) generator.node(0),
          ...generator.edgeCases(),
        ];
        await _compare(oracle, nodes, 'seed $seed');
      });
    },
  );
}

Future<void> _compare(_Oracle oracle, List<Node> nodes, String replay) async {
  final ours = [for (final n in nodes) encodeBinaryNode(n)];
  final encoded = await oracle.ask([
    for (final n in nodes) {'encode': _view(n, forEncoding: true)},
  ]);
  final decoded = await oracle.ask([
    for (final b in ours) {'decode': _hex(b)},
  ]);
  for (var i = 0; i < nodes.length; i++) {
    final node = nodes[i];
    final why = '$replay, node $i: $node';

    // Same bytes from both encoders.
    expect(encoded[i].stringOrNull('error'), isNull, reason: why);
    expect(encoded[i].string('hex'), _hex(ours[i]), reason: why);

    // Decoding then encoding our bytes gives them back.
    final back = decodeBinaryNode(ours[i]);
    expect(_hex(encodeBinaryNode(back)), _hex(ours[i]), reason: why);

    // Baileys reads our bytes as we do.
    expect(decoded[i].stringOrNull('error'), isNull, reason: why);
    // Compared as values: the reply's keys come back sorted.
    expect(
      decoded[i].raw('node'),
      jsonDecode(
        replaceNonInterchangeCharacters(
          jsonEncode(_view(back, forEncoding: false)),
        ),
      ),
      reason: why,
    );
  }
}

/// [node] as the oracle's JSON, with values as Baileys spells them: for
/// encoding, the string its encoder parses back into the same JID; for
/// decoding, the string its decoder makes.
Map<String, Object?> _view(Node node, {required bool forEncoding}) {
  String value(NodeValue v) => switch (v) {
    TextValue(:final text) => text,
    JidValue(:final jid) => _jidString(jid, forEncoding: forEncoding),
  };
  return {
    'tag': node.tag,
    'attrs': [
      for (final MapEntry(:key, value: v) in node.attributes.entries)
        [key, value(v)],
    ],
    'content': switch (node.content) {
      null => null,
      BytesContent(:final bytes) => {'bytes': _hex(bytes)},
      ChildrenContent(:final children) => {
        'children': [
          for (final c in children) _view(c, forEncoding: forEncoding),
        ],
      },
      ValueContent(value: final v) => {'text': value(v)},
    },
  };
}

String _jidString(Jid jid, {required bool forEncoding}) => switch (jid) {
  UserAtServerJid(:final user, :final server) => '$user@$server',
  // Baileys' jidEncode drops a device of 0 and an agent; its jidDecode
  // reads `user_agent:device@server`.
  DeviceJid(:final user, :final device, :final server, :final domain) =>
    forEncoding
        ? '$user${domain == null ? '_${jid.domainOrAgentByte}' : ''}'
              ':$device@$server'
        : '$user${device == 0 ? '' : ':$device'}@$server',
  MessengerDeviceJid() || InteropDeviceJid() => throw ArgumentError.value(
    jid,
    'jid',
    'has no Baileys encoder',
  ),
};

String _hex(List<int> bytes) =>
    [for (final b in bytes) b.toRadixString(16).padLeft(2, '0')].join();

List<String> _strings(Object? value) => [
  if (value is List<Object?>)
    for (final item in value)
      if (item is String) item else throw FormatException('not a string: $item')
  else
    throw FormatException('not a list: $value'),
];

final class _Oracle {
  _Oracle._(this._process, this._replies);

  static Future<_Oracle> start() async {
    final process = await Process.start('node', [
      'test/baileys_oracle/oracle.mjs',
      _wabinaryDir,
    ]);
    process.stderr.transform(utf8.decoder).listen(stderr.write);
    final replies = StreamIterator(
      process.stdout.transform(utf8.decoder).transform(const LineSplitter()),
    );
    return _Oracle._(process, replies);
  }

  final Process _process;
  final StreamIterator<String> _replies;

  /// One reply per request, in order.
  Future<List<JsonObject>> ask(List<Map<String, Object?>> requests) async {
    // Write and read at once, so neither pipe fills up and stalls the other.
    final writing = () async {
      for (final r in requests) {
        _process.stdin.writeln(jsonEncode(r));
      }
      await _process.stdin.flush();
    }();
    final replies = <JsonObject>[];
    while (replies.length < requests.length) {
      if (!await _replies.moveNext()) throw StateError('the oracle exited');
      // Random text can hold lone surrogates, which JSON can't carry whole;
      // both sides compare them replaced.
      replies.add(
        JsonObject.decodeReplacingNonInterchangeCharacters(_replies.current),
      );
    }
    await writing;
    return replies;
  }

  Future<void> close() async {
    await _process.stdin.close();
    await _process.exitCode;
  }
}

final class _NodeGenerator {
  _NodeGenerator(this._random);

  final Random _random;

  static final _allTokens = [
    ...singleByteTokens.skip(1),
    for (final d in doubleByteTokens) ...d,
  ];
  static final _keyTokens = [
    for (final t in _allTokens)
      if (!RegExp(r'^\d+$').hasMatch(t) && t != 'constructor') t,
  ];

  T _pick<T>(List<T> from) => from[_random.nextInt(from.length)];
  bool _chance(int percent) => _random.nextInt(100) < percent;

  String _from(String alphabet, int length) => String.fromCharCodes([
    for (var i = 0; i < length; i++)
      alphabet.codeUnitAt(_random.nextInt(alphabet.length)),
  ]);

  String _word() =>
      _from('abcdefghijklmnopqrstuvwxyz-_.:', 1 + _random.nextInt(8));

  String _text() => switch (_random.nextInt(12)) {
    // Packable characters with their neighbours just outside each range.
    10 => _from('0123456789ABCDEF-./:G`', 1 + _random.nextInt(6)),
    0 || 1 => _pick(_allTokens),
    2 => _from('0123456789-.', 1 + _random.nextInt(127)),
    3 => _from('0123456789', 128 + _random.nextInt(20)),
    4 => _from('0123456789ABCDEF', 1 + _random.nextInt(127)),
    5 => _from('0123456789abcdefABCDEF', 1 + _random.nextInt(40)),
    6 => _from(_printable, _random.nextInt(255)),
    7 => _from(_printable, 256 + _random.nextInt(800)),
    8 => String.fromCharCodes([
      for (var i = 0; i < 1 + _random.nextInt(20); i++)
        _pick(const [0xe9, 0x4e2d, 0x1f600, 0x1f468, 0x200d, 0x41]),
    ]),
    9 => '',
    _ => _word(),
  };

  static final _printable = String.fromCharCodes([
    for (var c = 0x20; c < 0x7f; c++)
      if (c != 0x40) c,
  ]);

  // A JID user Baileys' jidDecode keeps whole: no ':', '_' or '@'.
  String _user() => switch (_random.nextInt(5)) {
    0 => _from('0123456789', 1 + _random.nextInt(15)),
    1 => _pick([
      for (final t in _allTokens)
        if (!t.contains(':') && !t.contains('_')) t,
    ]),
    2 => '',
    3 => _from('0123456789ABCDEF', 1 + _random.nextInt(20)),
    _ => _from('abcdefghijklmnopqrstuvwxyz.-', 1 + _random.nextInt(12)),
  };

  Jid _jid() {
    if (_chance(50)) {
      final server = _chance(80)
          ? _pick(const [
              JidServer.user,
              JidServer.group,
              JidServer.legacyUser,
              JidServer.broadcast,
              JidServer.lid,
              JidServer.newsletter,
              JidServer.hosted,
              JidServer.hostedLid,
              JidServer.bot,
              JidServer.messenger,
              JidServer.interop,
            ])
          : JidServer.parse(
              _from('abcdefghijklmnopqrstuvwxyz.', 1 + _random.nextInt(10)),
            )!;
      return UserAtServerJid(_user(), server);
    }
    final device = _chance(30) ? 0 : _random.nextInt(256);
    if (_chance(15)) {
      int agent;
      do {
        agent = _random.nextInt(256);
      } while (JidDomain.ofByte(agent) != null);
      return DeviceJid.withAgent(_user(), agent, device);
    }
    return DeviceJid(_user(), _pick(JidDomain.values), device);
  }

  NodeValue _value() => _chance(25) ? JidValue(_jid()) : TextValue(_text());

  Node node(int depth) {
    final attributes = <String, NodeValue>{};
    for (var n = _random.nextInt(7); n > 0; n--) {
      final key = _chance(60) ? _pick(_keyTokens) : _word();
      if (key == '__proto__') continue;
      attributes[key] = _value();
    }
    final tag = _chance(70) ? _pick(_keyTokens) : _word();
    final content = switch (_random.nextInt(depth < 3 ? 5 : 3)) {
      0 => null,
      1 => BytesContent([
        for (var i = 0; i < _random.nextInt(_chance(10) ? 1000 : 64); i++)
          _random.nextInt(256),
      ]),
      2 => ValueContent(_value()),
      _ => ChildrenContent([
        for (var i = _random.nextInt(5); i > 0; i--) node(depth + 1),
      ]),
    };
    return Node(tag, attributes: attributes, content: content);
  }

  /// The length boundaries a random run would rarely hit.
  List<Node> edgeCases() => [
    Node('iq', content: ChildrenContent(List.filled(300, Node('ping')))),
    Node('iq', content: ChildrenContent([])),
    Node('enc', content: BytesContent(List.filled(255, 1))),
    Node('enc', content: BytesContent(List.filled(256, 2))),
    Node('enc', content: BytesContent(List.filled((1 << 20) - 1, 3))),
    Node('enc', content: BytesContent(List.filled(1 << 20, 4))),
    Node('enc', content: const ValueContent(TextValue(''))),
    Node(
      'iq',
      attributes: {for (var i = 0; i < 130; i++) 'k$i': TextValue('v$i')},
    ),
    Node('iq', attributes: {'id': TextValue('7' * 127)}),
    Node('iq', attributes: {'id': TextValue('7' * 128)}),
    Node('iq', attributes: {'id': TextValue('A' * 127)}),
    Node('iq', attributes: {'id': TextValue('x' * 255)}),
    Node('iq', attributes: {'id': TextValue('x' * 256)}),
  ];
}
