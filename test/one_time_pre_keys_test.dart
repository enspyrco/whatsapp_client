import 'dart:convert';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';
import 'package:test/test.dart';

import 'support/pair_success_fixture.dart';
import 'support/pre_key_stores.dart';

List<int> ids(List<OneTimePreKey> keys) => [for (final k in keys) k.id.value];

final _givenAt = DateTime.utc(2026, 12, 5, 4, 30);

PreKeyId _id(int value) => PreKeyId.parse(value)!;

Future<List<OneTimePreKey>> _batch(OneTimePreKeys held, int count) async =>
    (await held.nextUpload(count))!.$2;

Future<JsonObject> _roundTrip(OneTimePreKeys held) async =>
    JsonObject.decode(jsonEncode(await held.toJson()));

void main() {
  group('PreKeyId', () {
    test('runs from 1 to 0xffffff', () {
      expect(PreKeyId.parse(0), isNull);
      expect(PreKeyId.parse(1), PreKeyId.first);
      expect(PreKeyId.parse(0xffffff)?.value, PreKeyId.largest);
      expect(PreKeyId.parse(0x1000000), isNull);
    });

    test('goes on the wire as three big-endian bytes', () {
      expect(PreKeyId.parse(0x010203)!.wire, [1, 2, 3]);
      expect(PreKeyId.first.wire, [0, 0, 1]);
    });
  });

  group('OneTimePreKeys', () {
    test('numbers new keys from 1', () async {
      final (held, batch) = (await OneTimePreKeys.none().nextUpload(3))!;
      expect(ids(batch), [1, 2, 3]);
      expect(held.uploadedCount, 0);
      expect(held[_id(2)]?.publicKey, batch[1].publicKey);
    });

    test('uploads keys saved but never uploaded before making more', () async {
      final (held, first) = (await OneTimePreKeys.none().nextUpload(3))!;
      final again = await _batch(held, 5);
      expect(ids(again), [1, 2, 3, 4, 5]);
      for (var i = 0; i < 3; i++) {
        expect(again[i].publicKey, first[i].publicKey);
      }
    });

    test('makes fresh keys after an upload is accepted', () async {
      final uploaded = await uploadedKeys(3);
      expect(uploaded.uploadedCount, 3);
      expect(ids(await _batch(uploaded, 2)), [4, 5]);
    });

    test('marks only the keys the server accepted', () async {
      final (held, _) = (await OneTimePreKeys.none().nextUpload(3))!;
      final some = held.uploaded([_id(1), _id(3)]);
      expect(some.uploadedCount, 2);
      expect(ids(await _batch(some, 1)), [2]);
      expect(some.uploaded([_id(1)]).uploadedCount, 2);
    });

    test('forgets a spent key, and reissues no id still held', () async {
      final spent = (await uploadedKeys(3)).without(_id(3));
      expect(spent[_id(3)], isNull);
      expect(spent.uploadedCount, 2);
      expect(ids(await _batch(spent, 1)), [4], reason: 'counts on first');
    });

    test('survives JSON', () async {
      final (held, batch) = (await OneTimePreKeys.none().nextUpload(4))!;
      final (saved, given) = await giveKey(
        held.uploaded([batch[0].id, batch[1].id]),
        testSender,
        _givenAt,
      );
      final restored = await OneTimePreKeys.fromJson(await _roundTrip(saved));
      expect(restored.uploadedCount, 2);
      for (final key in [...batch, given]) {
        expect(restored[key.id]?.publicKey, key.publicKey);
      }
      expect(restored.givenAt(given.id), _givenAt);
      expect(ids(await _batch(restored, 3)), [3, 4, 6]);
      expect(
        restored.refusalFor(testSender, limits: (perSender: 1, overall: 9)),
        GivenKeyRefusal.senderLimit,
        reason: 'the sender is kept',
      );
    });

    test('a key given directly is held but never uploaded', () async {
      final (held, batch) = (await OneTimePreKeys.none().nextUpload(2))!;
      final (given, key) = await giveKey(held, testSender, _givenAt);
      expect(key.id, _id(3));
      expect(given[key.id]?.publicKey, key.publicKey);
      final (withMore, next) = (await given.nextUpload(2))!;
      expect(ids(next), [1, 2]);
      final uploaded = withMore.uploaded(ids(batch).map(_id));
      final (afterUpload, fresh) = (await uploaded.nextUpload(1))!;
      expect(ids(fresh), [4], reason: 'skips 3, which went out directly');
      expect(afterUpload.uploaded([fresh.single.id]).uploadedCount, 3);
    });

    test('a key given directly retires once held for its whole life, and '
        'no uploadable key ever does', () async {
      final (held, batch) = (await OneTimePreKeys.none().nextUpload(2))!;
      final (first, a) = await giveKey(held, testSender, _givenAt);
      final later = _givenAt.add(const Duration(hours: 1));
      final (both, b) = await giveKey(first, testSender, later);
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
    });
  });

  group('ids that come back', () {
    JsonObject stored({required int next, List<int> keyIds = const []}) =>
        JsonObject.of({
          'next': next,
          'keys': [
            for (final id in keyIds)
              {
                'id': id,
                'privateKey': base64.encode(List.filled(32, id % 256)),
                'uploaded': true,
              },
          ],
          'givenDirectly': const <Object?>[],
        });

    test('the largest id is followed by 1', () async {
      final held = await OneTimePreKeys.fromJson(stored(next: 0xffffff));
      expect(ids(await _batch(held, 2)), [0xffffff, 1]);
    });

    test('ids still held are skipped after the wrap', () async {
      final held = await OneTimePreKeys.fromJson(
        stored(next: 0xffffff, keyIds: [1, 2]),
      );
      expect(ids(await _batch(held, 2)), [0xffffff, 3]);
      final (_, given) = await giveKey(held, testSender, _givenAt);
      expect(given.id, _id(0xffffff));
    });

    test('a used id is reissued once the count comes round', () async {
      final spent = (await uploadedKeys(3)).without(_id(2));
      final smaller = OneTimePreKeys.none(lastId: 3);
      expect(ids(await _batch(spent, 1)), [4], reason: 'not yet round');
      final full = await withUploaded(smaller, 3);
      final reissued = await _batch(full.without(_id(2)), 1);
      expect(ids(reissued), [2]);
    });

    test('with every id held, uploads come up short, then stop, and no key '
        'is given', () async {
      final none = OneTimePreKeys.none(lastId: 3);
      final (held, batch) = (await none.nextUpload(5))!;
      expect(ids(batch), [1, 2, 3], reason: 'as many as there are ids');
      final full = held.uploaded(ids(batch).map(_id));
      expect(await full.nextUpload(5), isNull, reason: 'never an empty batch');
      expect(
        await full.giveTo(testSender, _givenAt),
        isA<KeyNotGiven>().having(
          (n) => n.refusal,
          'refusal',
          GivenKeyRefusal.idsFull,
        ),
      );
    });

    test('marking an upload survives the wrap', () async {
      final full = await withUploaded(OneTimePreKeys.none(lastId: 3), 3);
      final (again, batch) = (await full.without(_id(1)).nextUpload(1))!;
      expect(ids(batch), [1]);
      expect(again.uploadedCount, 2, reason: 'the new key 1 is not uploaded');
      expect(again.uploaded([_id(1)]).uploadedCount, 3);
    });
  });

  group('limits on keys given', () {
    test('a ninth key to one sender is refused, its eight all held, and '
        'another sender still gets one', () async {
      var held = OneTimePreKeys.none();
      final given = <OneTimePreKey>[];
      for (var i = 0; i < defaultGivenKeyLimits.perSender; i++) {
        final (more, key) = await giveKey(held, testSender, _givenAt);
        held = more;
        given.add(key);
      }
      final ninth = await held.giveTo(testSender, _givenAt);
      expect(
        ninth,
        isA<KeyNotGiven>().having(
          (n) => n.refusal,
          'refusal',
          GivenKeyRefusal.senderLimit,
        ),
      );
      for (final key in given) {
        expect(held[key.id], isNotNull);
      }
      expect(await held.giveTo(senderNumbered(2), _givenAt), isA<KeyGiven>());
    });

    test('the device-wide limit refuses every sender until a key ages '
        'out', () async {
      const limits = (perSender: 8, overall: 3);
      var held = OneTimePreKeys.none();
      for (var device = 1; device <= 3; device++) {
        final at = _givenAt.add(Duration(hours: device));
        (held, _) = await giveKey(
          held,
          senderNumbered(device),
          at,
          limits: limits,
        );
      }
      final refused = await held.giveTo(
        senderNumbered(4),
        _givenAt,
        limits: limits,
      );
      expect(
        refused,
        isA<KeyNotGiven>().having(
          (n) => n.refusal,
          'refusal',
          GivenKeyRefusal.deviceLimit,
        ),
      );
      expect(held.refusalFor(senderNumbered(4), limits: limits), isNotNull);
      final (aged, retired) = held.retireGiven(
        _givenAt.add(givenKeyLife).add(const Duration(hours: 1)),
      );
      expect(retired, hasLength(1));
      expect(
        await aged.giveTo(senderNumbered(4), _givenAt, limits: limits),
        isA<KeyGiven>(),
      );
    });

    test('a flood from one device holds its eight and no more', () async {
      var held = OneTimePreKeys.none();
      var givenCount = 0;
      for (var i = 0; i < 10000; i++) {
        if (await held.giveTo(testSender, _givenAt) case KeyGiven(
          held: final more,
        )) {
          held = more;
          givenCount++;
        }
      }
      expect(givenCount, defaultGivenKeyLimits.perSender);
      expect(await held.giveTo(senderNumbered(2), _givenAt), isA<KeyGiven>());
    });
  });

  group('reading', () {
    Future<JsonObject> withGiven() async {
      final (held, _) = await giveKey(
        await uploadedKeys(1),
        testSender,
        _givenAt,
      );
      return _roundTrip(held);
    }

    JsonObject without(JsonObject json, String list, String field) =>
        json.withFields({
          list: [
            for (final entry in json.objects(list)) entry.without([field]),
          ],
        });

    for (final (list, field) in [
      ('keys', 'uploaded'),
      ('givenDirectly', 'sender'),
      ('givenDirectly', 'givenAt'),
    ]) {
      test('refuses an entry of $list without $field', () async {
        await expectLater(
          OneTimePreKeys.fromJson(without(await withGiven(), list, field)),
          throwsA(isA<JsonFieldException>()),
        );
      });
    }

    test('refuses a given key whose sender is no address', () async {
      final json = await withGiven();
      final bad = json.withFields({
        'givenDirectly': [
          for (final entry in json.objects('givenDirectly'))
            entry.withFields({'sender': 'not an address'}),
        ],
      });
      await expectLater(
        OneTimePreKeys.fromJson(bad),
        throwsA(isA<JsonFieldException>()),
      );
    });

    test('refuses an id held twice, in one list or both', () async {
      final json = await withGiven();
      final keys = json.objects('keys');
      for (final bad in [
        json.withFields({
          'keys': [...keys, ...keys],
        }),
        json.withFields({
          'givenDirectly': [
            for (final entry in json.objects('givenDirectly'))
              entry.withFields({'id': keys.single.integer('id')}),
          ],
        }),
      ]) {
        await expectLater(
          OneTimePreKeys.fromJson(bad),
          throwsA(isA<JsonFieldException>()),
        );
      }
    });

    test('refuses an id out of range', () async {
      final json = await withGiven();
      for (final bad in [
        json.withFields({'next': 0}),
        json.withFields({'next': 0x1000000}),
      ]) {
        await expectLater(
          OneTimePreKeys.fromJson(bad),
          throwsA(isA<JsonFieldException>()),
        );
      }
    });
  });

  group('SignalAddress', () {
    test('reads back what it writes', () {
      for (final text in ['61400000009.1', '123456_1.0', 'abc.255']) {
        expect('${SignalAddress.parse(text)}', text);
      }
      for (final text in ['61400000009', '.1', 'a.256', 'a b.1', 'a_.1']) {
        expect(SignalAddress.parse(text), isNull, reason: text);
      }
    });
  });

  group('DeviceCredentials', () {
    test('writes format 3 with its pre-keys', () async {
      final keys = await withUploaded(OneTimePreKeys.none(), 2);
      final credentials = DeviceCredentials(
        await fixtureKeys(),
        oneTimePreKeys: keys,
      );
      final json = JsonObject.decode(jsonEncode(await credentials.toJson()));
      expect(json.integer('format'), 3);
      final restored = await DeviceCredentials.fromJson(json);
      expect(restored.oneTimePreKeys.uploadedCount, 2);
      expect(
        restored.oneTimePreKeys[PreKeyId.first]?.publicKey,
        keys[PreKeyId.first]?.publicKey,
      );
    });

    test('refuses any other format: an older file means linking '
        'again', () async {
      final current = await DeviceCredentials(await fixtureKeys()).toJson();
      for (final format in [1, 2, 4]) {
        await expectLater(
          DeviceCredentials.fromJson(current.withFields({'format': format})),
          throwsA(isA<JsonFieldException>()),
          reason: 'format $format',
        );
      }
    });
  });
}
