// Reads what Go libsignal v0.2.3's group cipher encrypted, in the order
// its own receiver read it, and fails where it failed. The vectors come
// from test/libsignal_oracle/group_vectors_test.go, run as its header
// says; they hold only keys made for the test.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// What the Go receiver got from one delivery.
sealed class _Delivery {
  const _Delivery(this.bytes);

  final Uint8List bytes;

  static _Delivery fromJson(JsonObject json) {
    final bytes = _hex(json.string('bytes'));
    return switch (json.string('kind')) {
      'skdm' => _Distribution(bytes),
      'skmsg' => switch (json.stringOrNull('failure')) {
        null => _Read(bytes, _hex(json.string('plaintext'))),
        'duplicate' => _Failed(bytes, DecryptFailure.duplicate),
        'tooFarAhead' => _Failed(bytes, DecryptFailure.tooFarAhead),
        final other => throw JsonFieldException('failure', 'known: $other'),
      },
      final other => throw JsonFieldException('kind', 'known: $other'),
    };
  }
}

final class _Distribution extends _Delivery {
  const _Distribution(super.bytes);
}

final class _Read extends _Delivery {
  const _Read(super.bytes, this.plaintext);

  final Uint8List plaintext;
}

/// Go's ErrOldCounter, which this port splits: a message from before this
/// device had the key is beforeSenderKey, not duplicate.
final class _Failed extends _Delivery {
  const _Failed(super.bytes, this.failure);

  final DecryptFailure failure;
}

final class _Scenario {
  _Scenario.fromJson(JsonObject json)
    : name = json.string('name'),
      deliveries = [
        for (final d in json.objects('deliveries')) _Delivery.fromJson(d),
      ];

  final String name;
  final List<_Delivery> deliveries;
}

Matcher _fails(DecryptFailure failure) => throwsA(
  isA<SignalDecryptException>().having((e) => e.failure, 'failure', failure),
);

SenderKeyMessage _message(Uint8List bytes) => SenderKeyMessage.parse(bytes)!;

SenderKeyDistribution _distribution(Uint8List bytes) =>
    SenderKeyDistribution.parse(bytes)!;

/// Plays [deliveries] into [record], checking each against Go; with
/// [throughJson], the record is saved and read back after every step.
Future<SenderKeyRecord> _play(
  List<_Delivery> deliveries, {
  SenderKeyRecord record = SenderKeyRecord.empty,
  bool throughJson = false,
  Set<DecryptFailure> Function(int index, _Failed failed)? accept,
}) async {
  for (final (i, delivery) in deliveries.indexed) {
    switch (delivery) {
      case _Distribution(:final bytes):
        record = record.withDistribution(_distribution(bytes));
      case _Read(:final bytes, :final plaintext):
        final result = await record.decrypt(_message(bytes));
        expect(result.plaintext, plaintext, reason: 'delivery $i');
        record = result.record;
      case final _Failed failed:
        final allowed = accept?.call(i, failed) ?? {failed.failure};
        await expectLater(
          record.decrypt(_message(failed.bytes)),
          throwsA(
            isA<SignalDecryptException>().having(
              (e) => e.failure,
              'failure',
              isIn(allowed),
            ),
          ),
          reason: 'delivery $i',
        );
    }
    if (throughJson) {
      record = SenderKeyRecord.fromJson(
        JsonObject.decode(jsonEncode(record.toJson())),
      );
    }
  }
  return record;
}

void main() {
  final scenarios = [
    for (final s in JsonObject.decode(
      File('test/support/group_vectors.json').readAsStringSync(),
    ).objects('scenarios'))
      _Scenario.fromJson(s),
  ];
  _Scenario named(String start) =>
      scenarios.singleWhere((s) => s.name.startsWith(start));
  final inOrder = named('in order');
  final joinedLate = named('joined after');
  final newKey = named('a new sender key');

  Set<DecryptFailure> splitOldCounter(int index, _Failed failed) =>
      failed.failure == DecryptFailure.duplicate
      ? {DecryptFailure.duplicate, DecryptFailure.beforeSenderKey}
      : {failed.failure};

  for (final scenario in scenarios) {
    test('reads "${scenario.name}" as Go did', () async {
      await _play(scenario.deliveries, accept: splitOldCounter);
    });

    test('reads "${scenario.name}" as Go did, saved and read back '
        'after every step', () async {
      await _play(
        scenario.deliveries,
        throughJson: true,
        accept: splitOldCounter,
      );
    });
  }

  test('a message delivered twice is a duplicate', () async {
    // Delivery 7 is message 2 again, after the chain has passed it.
    await _play(inOrder.deliveries);
  });

  test('a message sent before the key was given is beforeSenderKey, '
      'not a duplicate', () async {
    final record = SenderKeyRecord.empty.withDistribution(
      _distribution(joinedLate.deliveries[0].bytes),
    );
    final saved = SenderKeyRecord.fromJson(
      JsonObject.decode(jsonEncode(record.toJson())),
    );
    for (final held in [record, saved]) {
      expect(held.states.single.firstIteration, 3);
      await expectLater(
        held.decrypt(_message(joinedLate.deliveries[1].bytes)),
        _fails(DecryptFailure.beforeSenderKey),
      );
    }
  });

  test('a message with no key for its id is noSenderKey', () async {
    final skmsg = _message(inOrder.deliveries[1].bytes);
    await expectLater(
      SenderKeyRecord.empty.decrypt(skmsg),
      _fails(DecryptFailure.noSenderKey),
    );
    final otherKey = SenderKeyRecord.empty.withDistribution(
      _distribution(newKey.deliveries[2].bytes),
    );
    await expectLater(
      otherKey.decrypt(_message(newKey.deliveries[1].bytes)),
      _fails(DecryptFailure.noSenderKey),
    );
  });

  group('a changed byte fails the signature', () {
    late SenderKeyRecord record;
    late Uint8List bytes;
    setUp(() {
      record = SenderKeyRecord.empty.withDistribution(
        _distribution(inOrder.deliveries[0].bytes),
      );
      bytes = inOrder.deliveries[1].bytes;
    });

    for (final (where, offset) in [
      ('in the ciphertext', -70),
      ('in the signature', -1),
      ('in the version byte', 0),
    ]) {
      test(where, () async {
        final changed = Uint8List.fromList(bytes);
        final at = offset < 0 ? changed.length + offset : offset;
        // Bit 0 keeps the version nibble at 3.
        changed[at] ^= 0x01;
        await expectLater(
          record.decrypt(_message(changed)),
          _fails(DecryptFailure.badSignature),
        );
      });
    }

    test('and the original still reads afterwards', () async {
      final result = await record.decrypt(_message(bytes));
      expect(utf8.decode(result.plaintext), 'first');
    });
  });

  test('a distribution delivered again keeps the chain where it is, '
      'so read messages stay read and skipped ones stay readable', () async {
    final skdm = _distribution(inOrder.deliveries[0].bytes);
    // Read message 0, then 4: messages 1 to 3 are skipped, their seeds
    // kept.
    var record = SenderKeyRecord.empty.withDistribution(skdm);
    record = (await record.decrypt(_message(inOrder.deliveries[1].bytes)))
        .record;
    record = (await record.decrypt(_message(inOrder.deliveries[3].bytes)))
        .record;
    final again = record.withDistribution(skdm);
    expect(again.states, hasLength(1));
    expect(again.states.single.chain.iteration, 5);
    expect(again.states.single.skipped.map((s) => s.iteration), [1, 2, 3]);
    await expectLater(
      again.decrypt(_message(inOrder.deliveries[1].bytes)),
      _fails(DecryptFailure.duplicate),
    );
    // Delivery 2 is message 1, skipped above.
    final read = await again.decrypt(_message(inOrder.deliveries[2].bytes));
    expect(utf8.decode(read.plaintext), 'second');
  });

  test('a distribution under a known id but another signing key replaces '
      'the old key', () async {
    final skdm = _distribution(inOrder.deliveries[0].bytes);
    final record = SenderKeyRecord.empty.withDistribution(skdm);
    final forged = Uint8List.fromList(inOrder.deliveries[0].bytes);
    // The signing key is the last 33 bytes: type byte, then the key.
    forged[forged.length - 1] ^= 0x01;
    final replaced = record.withDistribution(_distribution(forged));
    expect(replaced.states, hasLength(1));
    await expectLater(
      replaced.decrypt(_message(inOrder.deliveries[1].bytes)),
      _fails(DecryptFailure.badSignature),
    );
  });

  test('a record keeps the newest $maxSenderKeys keys', () async {
    final skdm = inOrder.deliveries[0].bytes;
    var record = SenderKeyRecord.empty;
    for (var id = 1; id <= maxSenderKeys + 1; id++) {
      record = record.withDistribution(_withKeyId(skdm, id));
    }
    expect(record.states.map((s) => s.keyId), [6, 5, 4, 3, 2]);
  });

  group('parse refuses', () {
    test('a message too short to hold a signature', () {
      expect(SenderKeyMessage.parse(Uint8List(64)), isNull);
    });

    test('a message or distribution of another version', () {
      final message = Uint8List.fromList(inOrder.deliveries[1].bytes);
      message[0] = 0x23;
      expect(SenderKeyMessage.parse(message), isNull);
      final skdm = Uint8List.fromList(inOrder.deliveries[0].bytes);
      skdm[0] = 0x23;
      expect(SenderKeyDistribution.parse(skdm), isNull);
    });

    test('a distribution whose signing key is not a typed 33-byte key', () {
      final skdm = Uint8List.fromList(inOrder.deliveries[0].bytes);
      skdm[skdm.length - 33] = 0x06;
      expect(SenderKeyDistribution.parse(skdm), isNull);
    });
  });
}

/// [skdm] with its key id field (field 1, a varint) set to [id], which
/// must be under 128.
SenderKeyDistribution _withKeyId(Uint8List skdm, int id) {
  // Field 1 is first: 0x08, then the varint, which ends at the first
  // byte without its top bit.
  expect(skdm[1], 0x08);
  var end = 2;
  while (skdm[end] & 0x80 != 0) {
    end++;
  }
  return SenderKeyDistribution.parse([
    skdm[0],
    0x08,
    id,
    ...skdm.sublist(end + 1),
  ])!;
}
