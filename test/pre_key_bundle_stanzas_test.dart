// Reads a pre-key fetch reply whatsmeow 19d6135 marshalled, and checks each
// device's bundle against what whatsmeow's own nodeToPreKeyBundle made of
// the same bytes. The vectors come from
// test/whatsmeow_oracle/pre_key_bundle_vectors_test.go, run as its header
// says; they hold only keys made for the test. One bundle there has a
// tampered signature, which whatsmeow reads and this side refuses.
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/pre_key_bundle_stanzas.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// whatsmeow's ADString, `user.agent:device@server`, for a device.
String _adString(DeviceJid device) =>
    '${device.user}.0:${device.device}@${device.server}';

void main() {
  final vectors = JsonObject.decode(
    File('test/support/pre_key_bundle_vectors.json').readAsStringSync(),
  );
  final reply = decodeBinaryNode(_hex(vectors.string('reply')));
  final expected = vectors.objects('users');
  late List<FetchedPreKeyBundle> fetched;

  setUpAll(() async => fetched = (await preKeyBundlesOf(reply))!);

  test('reads every user whatsmeow reads, in order', () {
    expect(fetched.map((f) => _adString(f.device)), [
      for (final user in expected) user.string('jid'),
    ]);
  });

  test('reads each bundle as whatsmeow does', () {
    for (final (i, result) in fetched.indexed) {
      final want = expected[i];
      // The one bundle the Go side signed and then tampered with.
      final tampered = want.string('jid') == '123456789012345.0:7@lid';
      switch (result) {
        case PreKeyBundleFetched(:final bundle):
          expect(want.stringOrNull('error'), isNull);
          expect(tampered, isFalse, reason: 'the tampered bundle verified');
          expect(bundle.registrationId, want.integer('registrationId'));
          expect(bundle.identityKey, _hex(want.string('identity')));
          expect(bundle.signedPreKeyId, want.integer('signedPreKeyId'));
          expect(bundle.signedPreKey, _hex(want.string('signedPreKey')));
          final preKeyId = want.integerOrNull('preKeyId');
          expect(bundle.oneTimePreKey?.id.value, preKeyId);
          if (preKeyId != null) {
            expect(bundle.oneTimePreKey!.key, _hex(want.string('preKey')));
          }
        case PreKeyBundleRefused(:final problem, :final detail):
          if (tampered) {
            expect(want.stringOrNull('error'), isNull);
            expect(problem, PreKeyBundleProblem.badSignature);
          } else {
            expect(want.stringOrNull('error'), isNotNull, reason: detail);
            expect(problem, isNot(PreKeyBundleProblem.badSignature));
          }
      }
    }
  });

  test('a server error and a short registration are told apart', () {
    final refused = {
      for (final result in fetched.whereType<PreKeyBundleRefused>())
        result.device.device: result.problem,
    };
    expect(refused, {
      7: PreKeyBundleProblem.badSignature,
      9: PreKeyBundleProblem.serverError,
      11: PreKeyBundleProblem.malformed,
    });
  });

  test('a reply with no list is not a reply', () async {
    expect(await preKeyBundlesOf(Node('iq')), isNull);
  });

  test('the request names each device as whatsmeow writes it', () {
    final devices = [
      DeviceJid('61400000001', JidDomain.whatsapp, 0),
      DeviceJid('61400000001', JidDomain.whatsapp, 4),
      DeviceJid('123456789012345', JidDomain.lid, 0),
      DeviceJid('61400000001', JidDomain.hosted, 0),
    ];
    final [key] = preKeyBundleRequest(devices);
    expect(key.tag, 'key');
    expect(key.children, [
      for (final jid in <Jid>[
        const UserAtServerJid('61400000001', JidServer.user),
        devices[1],
        const UserAtServerJid('123456789012345', JidServer.lid),
        devices[3],
      ])
        Node(
          'user',
          attributes: {
            'jid': JidValue(jid),
            'reason': const TextValue('identity'),
          },
        ),
    ]);
  });
}
