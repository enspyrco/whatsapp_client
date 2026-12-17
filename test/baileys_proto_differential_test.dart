// Differential test of the generated protobufs (WhatsApp's proto2 schemas,
// from whatsmeow) against the reference client's (Baileys) protobuf.js
// schemas, run through test/baileys_oracle/proto_oracle.mjs under node.
//
// For each random message: Dart encodes it, Baileys decodes and re-encodes
// it, Dart decodes that and compares it with the original, field by field.
//
//   BAILEYS_WAPROTO_DIR            the reference client's WAProto (default: the
//                                  copy pinned in test/baileys_oracle)
//   DIFFERENTIAL_SEED              replay one run
//   DIFFERENTIAL_MESSAGES          random messages per type (default 200)
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:fixnum/fixnum.dart';
import 'package:whatsapp_client/src/proto/all_message_types.dart';
import 'package:whatsapp_client/src/proto/waAdv/WAAdv.pb.dart';
import 'package:whatsapp_client/src/proto/waCert/WACert.pb.dart';
import 'package:whatsapp_client/src/proto/waCompanionReg/WACompanionReg.pb.dart';
import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart';
import 'package:whatsapp_client/src/proto/waHistorySync/WAWebProtobufsHistorySync.pb.dart';
import 'package:whatsapp_client/src/proto/waWa6/WAWebProtobufsWa6.pb.dart';
import 'package:protobuf/protobuf.dart';
import 'package:test/test.dart';

final _waprotoDir =
    Platform.environment['BAILEYS_WAPROTO_DIR'] ??
    'test/baileys_oracle/node_modules/baileys/WAProto';

/// Each root a linked device sends or receives, by its name in Baileys.
final _roots = <String, GeneratedMessage Function()>{
  'HandshakeMessage': HandshakeMessage.new,
  'ClientPayload': ClientPayload.new,
  'NoiseCertificate': NoiseCertificate.new,
  'CertChain': CertChain.new,
  'ADVSignedDeviceIdentity': ADVSignedDeviceIdentity.new,
  'ADVDeviceIdentity': ADVDeviceIdentity.new,
  'ADVSignedKeyIndexList': ADVSignedKeyIndexList.new,
  'ADVKeyIndexList': ADVKeyIndexList.new,
  'DeviceProps': DeviceProps.new,
  'Message': Message.new,
  'HistorySync': HistorySync.new,
};

Future<void> main() async {
  final missing = !File('$_waprotoDir/index.js').existsSync();
  final seed =
      int.tryParse(Platform.environment['DIFFERENTIAL_SEED'] ?? '') ??
      Random().nextInt(1 << 32);
  final count =
      int.tryParse(Platform.environment['DIFFERENTIAL_MESSAGES'] ?? '') ?? 200;

  group(
    'against Baileys',
    skip: missing ? 'no Baileys at $_waprotoDir' : null,
    () {
      late _Oracle oracle;
      setUpAll(() async => oracle = await _Oracle.start());
      tearDownAll(() => oracle.close());

      for (final MapEntry(key: type, value: create) in _roots.entries) {
        test('$type (seed $seed, $count messages)', () async {
          final random = Random(seed ^ type.hashCode);
          final originals = [
            for (var i = 0; i < count; i++) _fill(create(), random, depth: 0),
          ];
          final replies = await oracle.ask([
            for (final m in originals)
              {'type': type, 'hex': _hex(m.writeToBuffer())},
          ]);

          // Meaning: each field comes back equal, or dropped because this
          // Baileys predates it.
          final dropped = <String>{};
          final common = <GeneratedMessage>[];
          for (final (i, original) in originals.indexed) {
            final back = _reply(replies[i], 'message $i');
            final decoded = create()..mergeFromBuffer(back);
            for (final difference in _diff(original, decoded, type)) {
              if (!difference.endsWith(': dropped')) fail(difference);
              dropped.add(difference);
            }
            common.add(_clearUnpackedRepeated(decoded));
          }

          // Bytes: on fields both know, encoded the same way, except the
          // repeated numbers and enums Baileys packs and WhatsApp doesn't.
          final again = await oracle.ask([
            for (final m in common)
              {'type': type, 'hex': _hex(m.writeToBuffer())},
          ]);
          for (final (i, message) in common.indexed) {
            final dart = message.writeToBuffer();
            final baileys = _reply(again[i], 'common message $i');
            if (!_sameBytes(dart, baileys)) {
              fail('$type $i: ${_firstDifference(dart, baileys)}');
            }
          }

          if (dropped.isNotEmpty) {
            print('$type: fields this Baileys drops: ${dropped.length}');
          }
        });
      }
    },
  );

  // Every field of every generated type, alone in a message of that type,
  // including types that only travel encoded inside another's bytes. Each
  // way Baileys differs is a line of _differencesFile, and nothing else
  // differs: Baileys reads the same values and writes the same bytes.
  test(
    'each field of each type, alone, against Baileys',
    skip: missing ? 'no Baileys at $_waprotoDir' : null,
    () async {
      final oracle = await _Oracle.start();
      addTearDown(oracle.close);
      // An enum field gets a probe for each of its values, since only the
      // number travels and a renumbered value would round-trip unnoticed.
      final probes = <(GeneratedMessage, FieldInfo<Object?>?)>[
        for (final create in allMessageTypes) ...[
          for (final field in create().info_.byIndex)
            for (final value in field.enumValues ?? const [null])
              (_withOnly(create(), field, value), field),
          (_required(create()), null),
        ],
      ];
      final [listing] = await oracle.ask([
        {'paths': true},
      ]);
      final baileysPaths = listing.strings('paths');
      final baileysName = <String, String?>{
        for (final create in allMessageTypes)
          create().info_.qualifiedMessageName: null,
      };
      for (final name in baileysName.keys.toList()) {
        baileysName[name] = _baileysPath(name, baileysPaths);
      }

      final asked = [
        for (final (probe, field) in probes)
          if (baileysName[probe.info_.qualifiedMessageName] case final path?)
            (probe, field, path),
      ];
      final replies = await oracle.ask([
        for (final (probe, _, path) in asked)
          {'type': path, 'hex': _hex(probe.writeToBuffer())},
      ]);

      final differences = <String>{
        for (final MapEntry(:key, :value) in baileysName.entries)
          if (value == null) '$key: no such type',
      };
      for (final (i, (probe, field, path)) in asked.indexed) {
        final type = probe.info_.qualifiedMessageName;
        final back = _reply(replies[i], 'probe $i');
        final decoded = probe.createEmptyInstance()..mergeFromBuffer(back);
        final dropped = _diff(probe, decoded, type).toList();
        for (final difference in dropped) {
          if (!difference.endsWith(': dropped')) fail(difference);
          differences.add(difference);
        }
        if (dropped.isNotEmpty) continue;

        final dart = _leaves(probe).toList()..sort();
        final baileys = [
          for (final leaf in replies[i].list('leaves')) _baileysLeaf(leaf),
        ]..sort();
        if (!_equal(dart, baileys)) {
          if (field == null || !field.isEnum) {
            fail('$type (Baileys $path) read $baileys where Dart wrote $dart');
          }
          final theirs = baileys.where((l) => !dart.contains(l)).join(', ');
          final ours = dart.where((l) => !baileys.contains(l)).join(', ');
          differences.add(
            '$type.${field.name}#${field.tagNumber}: '
            'Baileys reads $theirs for $ours',
          );
        }

        if (!_sameBytes(back, probe.writeToBuffer())) {
          if (field == null || !_isRepeatedScalar(field)) {
            fail('$type: Baileys re-encoded it differently');
          }
          differences.add('$type.${field.name}#${field.tagNumber}: packed');
        }
      }

      final found = differences.toList()..sort();
      final file = File(_differencesFile);
      if (Platform.environment['UPDATE_BAILEYS_DIFFERENCES'] == '1') {
        file.writeAsStringSync('${found.join('\n')}\n');
      }
      final recorded = file.readAsLinesSync().where((l) => l.isNotEmpty);
      expect(
        found,
        recorded.toList(),
        reason:
            'how the pinned Baileys differs; if a schema update is meant, '
            'rerun with UPDATE_BAILEYS_DIFFERENCES=1 and review the diff',
      );
      print('${probes.length} probes, ${found.length} differences');
    },
  );

  // WhatsApp's schema leaves `shards` unpacked, so each number is its own
  // field-14 entry. Baileys' proto3 copy packs it; whatsmeow's encoder gives
  // these bytes.
  test('ClientPayload.shards is written unpacked', () {
    final payload = ClientPayload()..shards.addAll([1, 300]);
    expect(_hex(payload.writeToBuffer()), '700170ac02');
  });
}

/// Where Baileys keeps a type whose name it gives to more than one message.
const _ambiguous = {
  'WAWebProtobufsE2E.SenderKeyDistributionMessage':
      'Message.SenderKeyDistributionMessage',
};

/// Baileys' path for whatsmeow's [qualified] type: its name if Baileys has
/// that path, else the one path in [paths] that ends with it, else null.
/// Baileys nests under `Message` many types whatsmeow keeps at the top of a
/// package. A name both ways is in [_ambiguous].
String? _baileysPath(String qualified, List<String> paths) {
  if (_ambiguous[qualified] case final path?) return path;
  final name = qualified.substring(qualified.indexOf('.') + 1);
  if (paths.contains(name)) return name;
  final matches = [
    for (final path in paths)
      if (path.endsWith('.$name')) path,
  ];
  return switch (matches) {
    [] => null,
    [final only] => only,
    _ => throw StateError(
      '$qualified could be any of $matches in Baileys; add it to _ambiguous',
    ),
  };
}

/// How the pinned Baileys differs from the generated code, one a line:
/// `Type: no such type`, `Type.field#tag: dropped` for a field it does not
/// have, and `Type.field#tag: packed` for a repeated number or enum it packs
/// and WhatsApp does not.
const _differencesFile = 'test/baileys_oracle/baileys_differences.txt';

bool _isRepeatedScalar(FieldInfo<Object?> field) =>
    field.isRepeated &&
    !field.isGroupOrMessage &&
    !PbFieldType.isBytes(field.type) &&
    PbFieldType.baseType(field.type) != PbFieldType.STRING_BIT;

/// Every number, string, bool and bytes value set in [message], at any
/// depth, written as [_baileysLeaf] writes Baileys' values.
Iterable<String> _leaves(GeneratedMessage message) sync* {
  for (final field in message.info_.byIndex) {
    final tag = field.tagNumber;
    final values = field.isRepeated
        ? _list(message, tag)
        : [if (message.hasField(tag)) message.getField(tag)];
    for (final value in values) {
      yield* switch (value) {
        GeneratedMessage() => _leaves(value),
        ProtobufEnum() => ['s:${value.name}'],
        Int64()
            when PbFieldType.baseType(field.type) == PbFieldType.UINT64_BIT ||
                PbFieldType.baseType(field.type) == PbFieldType.FIXED64_BIT =>
          ['s:${value.toStringUnsigned()}'],
        Int64() => ['s:$value'],
        num() => ['n:${value.toDouble()}'],
        bool() => ['b:$value'],
        String() => ['s:${replaceNonInterchangeCharacters(value)}'],
        List<int>() => ['s:${base64Encode(value)}'],
        _ => throw StateError('${field.name}: unexpected $value'),
      };
    }
  }
}

String _baileysLeaf(Object? leaf) => switch (leaf) {
  num() => 'n:${leaf.toDouble()}',
  bool() => 'b:$leaf',
  String() => 's:$leaf',
  _ => throw StateError('unexpected Baileys value $leaf'),
};

/// [message] with its required fields and [field] set, and nothing else. A
/// message value holds only its own required fields; its type has its own
/// probes.
GeneratedMessage _withOnly(
  GeneratedMessage message,
  FieldInfo<Object?> field, [
  ProtobufEnum? enumValue,
]) {
  final Object value = switch (field.subBuilder) {
    final build? => _required(build()),
    null =>
      enumValue ?? _telling(field) ?? _value(field, Random(field.tagNumber), 4),
  };
  final probe = _required(message);
  if (field.isRepeated) {
    _list(probe, field.tagNumber).add(value);
  } else {
    probe.setField(field.tagNumber, value);
  }
  return probe;
}

/// For an integer [field], a value every misreading of it changes: signed
/// or unsigned, zigzag or not, 32 or 64 bits. Null for any other field.
Object? _telling(FieldInfo<Object?> field) =>
    switch (PbFieldType.baseType(field.type)) {
      PbFieldType.INT32_BIT ||
      PbFieldType.SINT32_BIT ||
      PbFieldType.SFIXED32_BIT => -2,
      PbFieldType.UINT32_BIT || PbFieldType.FIXED32_BIT => 0xfffffffe,
      PbFieldType.INT64_BIT ||
      PbFieldType.SINT64_BIT ||
      PbFieldType.SFIXED64_BIT ||
      PbFieldType.UINT64_BIT ||
      PbFieldType.FIXED64_BIT => Int64(-2),
      _ => null,
    };

/// [message] with its required fields set, and nothing else. A required enum
/// takes its first value; each value has its own probe.
GeneratedMessage _required(GeneratedMessage message) {
  for (final field in message.info_.byIndex) {
    if (PbFieldType.isRequired(field.type)) {
      final value = field.enumValues?.first ?? _value(field, Random(0), 4);
      message.setField(field.tagNumber, value);
    }
  }
  return message;
}

Uint8List _reply(JsonObject reply, String what) {
  final error = reply.stringOrNull('error');
  if (error != null) fail('Baileys refused $what: $error');
  return _unhex(reply.string('hex'));
}

/// [message] with every repeated number and enum that is not packed cleared,
/// at any depth.
GeneratedMessage _clearUnpackedRepeated(GeneratedMessage message) {
  for (final field in message.info_.byIndex) {
    final tag = field.tagNumber;
    if (field.isGroupOrMessage) {
      final children = field.isRepeated
          ? _list(message, tag)
          : [if (message.hasField(tag)) message.getField(tag)];
      for (final child in children) {
        if (child is GeneratedMessage) _clearUnpackedRepeated(child);
      }
    } else if (field.isRepeated &&
        field.type & PbFieldType.PACKED_BIT == 0 &&
        !PbFieldType.isBytes(field.type) &&
        PbFieldType.baseType(field.type) != PbFieldType.STRING_BIT) {
      message.clearField(tag);
    }
  }
  return message;
}

/// Sets a random selection of [message]'s fields, every required one among
/// them, and returns it.
GeneratedMessage _fill(
  GeneratedMessage message,
  Random r, {
  required int depth,
}) {
  final chance = 0.3 / (depth + 1);
  for (final field in message.info_.byIndex) {
    final required = PbFieldType.isRequired(field.type);
    if (!required && r.nextDouble() > chance) continue;
    if (field.isGroupOrMessage && depth >= 5 && !required) continue;
    if (field.isRepeated) {
      final Object? list = message.getField(field.tagNumber);
      if (list is! List<Object?>) throw StateError('${field.name} not a list');
      for (var n = 1 + r.nextInt(3); n > 0; n--) {
        list.add(_value(field, r, depth));
      }
    } else {
      message.setField(field.tagNumber, _value(field, r, depth));
    }
  }
  return message;
}

Object _value(FieldInfo<Object?> field, Random r, int depth) {
  if (field.isGroupOrMessage) {
    final build = field.subBuilder;
    if (build == null) throw StateError('${field.name} has no builder');
    return _fill(build(), r, depth: depth + 1);
  }
  if (field.isEnum) {
    final values = field.enumValues;
    if (values == null || values.isEmpty) {
      throw StateError('${field.name} has no values');
    }
    return values[r.nextInt(values.length)];
  }
  final base = PbFieldType.baseType(field.type);
  return switch (base) {
    PbFieldType.BOOL_BIT => r.nextBool(),
    PbFieldType.STRING_BIT => _string(r),
    PbFieldType.BYTES_BIT => [
      for (var n = r.nextInt(40); n > 0; n--) r.nextInt(256),
    ],
    PbFieldType.DOUBLE_BIT => (r.nextDouble() - 0.5) * pow(10, r.nextInt(12)),
    PbFieldType.FLOAT_BIT => (Float32List(
      1,
    )..[0] = (r.nextDouble() - 0.5) * pow(10, r.nextInt(6)))[0],
    PbFieldType.UINT32_BIT || PbFieldType.FIXED32_BIT => _uint32(r),
    PbFieldType.INT32_BIT ||
    PbFieldType.SINT32_BIT ||
    PbFieldType.SFIXED32_BIT => _uint32(r).toSigned(32),
    PbFieldType.INT64_BIT ||
    PbFieldType.SINT64_BIT ||
    PbFieldType.SFIXED64_BIT ||
    PbFieldType.UINT64_BIT ||
    PbFieldType.FIXED64_BIT => Int64.fromInts(_uint32(r), _uint32(r)),
    _ => throw StateError('${field.name}: unexpected type $base'),
  };
}

/// Mostly small numbers, sometimes the edges, sometimes anything.
int _uint32(Random r) => switch (r.nextInt(4)) {
  0 => r.nextInt(128),
  1 => [0, 1, 127, 128, 0x7fffffff, 0x80000000, 0xffffffff][r.nextInt(7)],
  _ => r.nextInt(1 << 32),
};

String _string(Random r) {
  const alphabet = ['a', 'Z', '0', ' ', '@', 'é', 'Ω', '中', '😀', '\u{10FFFF}'];
  return [
    for (var n = r.nextInt(12); n > 0; n--)
      alphabet[r.nextInt(alphabet.length)],
  ].join();
}

/// Each field path where [b] differs from [a], as `Type.field#tag: what`.
Iterable<String> _diff(
  GeneratedMessage a,
  GeneratedMessage b,
  String at,
) sync* {
  for (final field in a.info_.byIndex) {
    final tag = field.tagNumber;
    final path = '$at.${field.name}#$tag';
    final inA = field.isRepeated ? _list(a, tag).isNotEmpty : a.hasField(tag);
    final inB = field.isRepeated ? _list(b, tag).isNotEmpty : b.hasField(tag);
    if (inA && !inB) {
      yield '$path: dropped';
      continue;
    }
    if (!inA && inB) {
      yield '$path: appeared';
      continue;
    }
    if (!inA) continue;
    if (field.isGroupOrMessage) {
      final as = field.isRepeated ? _list(a, tag) : [a.getField(tag)];
      final bs = field.isRepeated ? _list(b, tag) : [b.getField(tag)];
      if (as.length != bs.length) {
        yield '$path: ${as.length} items became ${bs.length}';
        continue;
      }
      for (var i = 0; i < as.length; i++) {
        final (x, y) = (as[i], bs[i]);
        if (x is GeneratedMessage && y is GeneratedMessage) {
          yield* _diff(x, y, x.info_.qualifiedMessageName);
        }
      }
    } else if (!_equal(a.getField(tag), b.getField(tag))) {
      yield '$path: value changed';
    }
  }
  if (b.unknownFields.isNotEmpty) yield '$at: unknown fields appeared';
}

List<Object?> _list(GeneratedMessage m, int tag) {
  final Object? value = m.getField(tag);
  if (value is! List<Object?>) throw StateError('tag $tag is not a list');
  return value;
}

bool _equal(Object? a, Object? b) => switch ((a, b)) {
  (final List<Object?> x, final List<Object?> y) =>
    x.length == y.length &&
        [for (var i = 0; i < x.length; i++) _equal(x[i], y[i])].every((e) => e),
  _ => a == b,
};

String _firstDifference(List<int> dart, List<int> baileys) {
  var i = 0;
  while (i < dart.length && i < baileys.length && dart[i] == baileys[i]) {
    i++;
  }
  String around(List<int> b) =>
      _hex(b.sublist(max(0, i - 4), min(b.length, i + 12)));
  return 'at byte $i of ${dart.length}/${baileys.length}, '
      'dart ${around(dart)} baileys ${around(baileys)}';
}

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

String _hex(List<int> bytes) =>
    [for (final b in bytes) b.toRadixString(16).padLeft(2, '0')].join();

Uint8List _unhex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

final class _Oracle {
  _Oracle._(this._process, this._replies);

  static Future<_Oracle> start() async {
    final process = await Process.start('node', [
      'test/baileys_oracle/proto_oracle.mjs',
      _waprotoDir,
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
    for (var i = 0; i < requests.length; i++) {
      if (!await _replies.moveNext()) throw StateError('oracle exited');
      // Random strings can hold lone surrogates, which JSON can't carry
      // whole; both sides compare them replaced.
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
