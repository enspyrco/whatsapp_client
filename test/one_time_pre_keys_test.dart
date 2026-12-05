import 'dart:convert';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:test/test.dart';

import 'support/pair_success_fixture.dart';

List<int> ids(List<OneTimePreKey> keys) => [for (final k in keys) k.id.value];

final _givenAt = DateTime.utc(2026, 12, 5, 4, 30);

void main() {
  group('PreKeyId', () {
    test('runs from 1 to 0xffffff', () {
      expect(PreKeyId.parse(0), isNull);
      expect(PreKeyId.parse(1), PreKeyId.first);
      expect(PreKeyId.parse(0xffffff)?.value, 0xffffff);
      expect(PreKeyId.parse(0x1000000), isNull);
      expect(() => PreKeyId.parse(0xffffff)!.next, throwsStateError);
    });

    test('goes on the wire as three big-endian bytes', () {
      expect(PreKeyId.parse(0x010203)!.wire, [1, 2, 3]);
      expect(PreKeyId.first.wire, [0, 0, 1]);
    });
  });

  group('OneTimePreKeys', () {
    test('numbers new keys from 1', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(3);
      expect(ids(batch), [1, 2, 3]);
      expect(held.uploadedCount, 0);
      expect(held[PreKeyId.parse(2)!]?.publicKey, batch[1].publicKey);
    });

    test('uploads keys saved but never uploaded before making more', () async {
      final (held, first) = await OneTimePreKeys.none().nextUpload(3);
      final (_, again) = await held.nextUpload(5);
      expect(ids(again), [1, 2, 3, 4, 5]);
      for (var i = 0; i < 3; i++) {
        expect(again[i].publicKey, first[i].publicKey);
      }
    });

    test('makes fresh keys after an upload is accepted', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(3);
      final uploaded = held.uploadedThrough(batch.last.id);
      expect(uploaded.uploadedCount, 3);
      final (_, next) = await uploaded.nextUpload(2);
      expect(ids(next), [4, 5]);
    });

    test('never takes back an upload', () async {
      final (held, _) = await OneTimePreKeys.none().nextUpload(3);
      final later = held
          .uploadedThrough(PreKeyId.parse(3)!)
          .uploadedThrough(PreKeyId.parse(1)!);
      expect(later.uploadedCount, 3);
    });

    test('forgets a spent key and never reuses its id', () async {
      final (held, _) = await OneTimePreKeys.none().nextUpload(3);
      final spent = held
          .uploadedThrough(PreKeyId.parse(3)!)
          .without(PreKeyId.parse(3)!);
      expect(spent[PreKeyId.parse(3)!], isNull);
      expect(spent.uploadedCount, 2);
      final (_, next) = await spent.nextUpload(1);
      expect(ids(next), [4]);
    });

    test('survives JSON', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(4);
      final saved = held.uploadedThrough(batch[1].id);
      final restored = await OneTimePreKeys.fromJson(
        JsonObject.decode(jsonEncode(await saved.toJson())),
      );
      expect(restored.uploadedCount, 2);
      for (final key in batch) {
        expect(restored[key.id]?.publicKey, key.publicKey);
      }
      final (_, next) = await restored.nextUpload(3);
      expect(ids(next), [3, 4, 5]);
    });

    test('a key given directly is held but never uploaded', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(2);
      final (given, key) = await held.giveDirectly(_givenAt);
      expect(key.id, PreKeyId.parse(3));
      expect(given[key.id]?.publicKey, key.publicKey);
      final (withMore, next) = await given.nextUpload(2);
      expect(ids(next), [1, 2]);
      final uploaded = withMore.uploadedThrough(batch.last.id);
      final (afterUpload, fresh) = await uploaded.nextUpload(1);
      expect(ids(fresh), [4], reason: 'skips 3, which went out directly');
      expect(afterUpload.uploadedThrough(fresh.last.id).uploadedCount, 3);
    });

    test('a key given directly stays so through JSON, and goes when '
        'spent', () async {
      final (held, _) = await OneTimePreKeys.none().nextUpload(1);
      final (given, key) = await held.giveDirectly(_givenAt);
      final restored = await OneTimePreKeys.fromJson(
        JsonObject.decode(jsonEncode(await given.toJson())),
        now: () => throw StateError('every entry has its time'),
      );
      expect(restored[key.id]?.publicKey, key.publicKey);
      expect(restored.givenAt(key.id), _givenAt);
      final (_, next) = await restored.nextUpload(2);
      expect(ids(next), [1, 3]);
      final spent = restored.without(key.id);
      expect(spent[key.id], isNull);
      expect(key.id, PreKeyId.parse(2));
      final (_, afterSpent) = await spent.nextUpload(2);
      expect(ids(afterSpent), [1, 3], reason: 'id 2 is never reused');
    });

    test('a key given directly retires once held for its whole life, and '
        'no uploadable key ever does', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(2);
      final (first, a) = await held.giveDirectly(_givenAt);
      final later = _givenAt.add(const Duration(hours: 1));
      final (both, b) = await first.giveDirectly(later);
      final lastMoment = _givenAt.add(givenKeyLife);

      final (same, none) = both.retireGiven(
        lastMoment.subtract(const Duration(milliseconds: 1)),
      );
      expect(none, isEmpty);
      expect(identical(same, both), isTrue);

      final (afterA, retiredA) = both.retireGiven(lastMoment);
      expect(retiredA, [a.id]);
      expect(afterA[a.id], isNull);
      expect(afterA[b.id], isNotNull);
      expect(afterA.givenAt(b.id), later);

      final (afterAll, retired) = both.retireGiven(
        lastMoment.add(const Duration(days: 400)),
      );
      expect(retired, [a.id, b.id]);
      for (final key in batch) {
        expect(afterAll[key.id], isNotNull, reason: 'uploadable keys stay');
      }
      final (_, next) = await afterAll.nextUpload(3);
      expect(ids(next), [1, 2, 5], reason: 'retired ids are never reused');
    });

    test('a key given directly before give times were kept reads as given '
        'at load', () async {
      final (held, _) = await OneTimePreKeys.none().nextUpload(1);
      final (given, key) = await held.giveDirectly(_givenAt);
      final json = await given.toJson();
      final withoutTime = json.withFields({
        'givenDirectly': [
          for (final entry in json.objects('givenDirectly'))
            {
              'id': entry.integer('id'),
              'privateKey': entry.string('privateKey'),
            },
        ],
      });
      final loadedAt = DateTime.utc(2026, 12, 6);
      final restored = await OneTimePreKeys.fromJson(
        withoutTime,
        now: () => loadedAt,
      );
      expect(restored[key.id]?.publicKey, key.publicKey);
      expect(restored.givenAt(key.id), loadedAt);
    });

    JsonObject stored(List<int> keyIds, int next) => JsonObject.of({
      'next': next,
      'keys': [
        for (final id in keyIds)
          {'id': id, 'privateKey': base64.encode(List.filled(32, id))},
      ],
    });

    test('refuses a key both for upload and given directly', () async {
      final (held, _) = await OneTimePreKeys.none().nextUpload(1);
      final json = await held.toJson();
      // Key 1 in both lists, each list in order and below next on its own.
      final both = json.withFields({'givenDirectly': json.objects('keys')});
      await expectLater(
        OneTimePreKeys.fromJson(both),
        throwsA(
          isA<JsonFieldException>().having(
            (e) => e.field,
            'field',
            'givenDirectly',
          ),
        ),
      );
    });

    test('refuses ids out of order, at or past next, or out of range', () {
      for (final (keyIds, next) in [
        ([2, 1], 3),
        ([1, 1], 3),
        ([1, 3], 3),
        ([0], 3),
        ([1], 0x1000000),
      ]) {
        expect(
          OneTimePreKeys.fromJson(stored(keyIds, next)),
          throwsA(isA<JsonFieldException>()),
          reason: '$keyIds next $next',
        );
      }
    });
  });

  group('DeviceCredentials', () {
    test('reads a format-1 file as holding no pre-keys', () async {
      final keys = await fixtureKeys();
      final format1 = JsonObject.of({'format': 1, 'keys': await keys.toJson()});
      final credentials = await DeviceCredentials.fromJson(format1);
      expect(credentials.oneTimePreKeys.uploadedCount, 0);
      final (_, batch) = await credentials.oneTimePreKeys.nextUpload(1);
      expect(ids(batch), [1]);
    });

    test('writes format 2 with its pre-keys', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(2);
      final credentials = DeviceCredentials(
        await fixtureKeys(),
        oneTimePreKeys: held.uploadedThrough(batch.last.id),
      );
      final json = JsonObject.decode(jsonEncode(await credentials.toJson()));
      expect(json.integer('format'), 2);
      final restored = await DeviceCredentials.fromJson(json);
      expect(restored.oneTimePreKeys.uploadedCount, 2);
      expect(
        restored.oneTimePreKeys[batch.first.id]?.publicKey,
        batch.first.publicKey,
      );
    });

    test('refuses a format it does not know', () async {
      final json = JsonObject.of({
        'format': 3,
        'keys': await (await fixtureKeys()).toJson(),
      });
      expect(
        DeviceCredentials.fromJson(json),
        throwsA(isA<JsonFieldException>()),
      );
    });
  });
}
