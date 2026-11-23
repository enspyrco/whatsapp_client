// A pair-success built by whatsmeow 19d6135 from fixed keys, with the
// account signature made by libsignal, and the reply this client must send.
// The generator is handover/tools/pair_fixture_test.go in the project's
// Claude folder: TestPairFixture prints these, and TestCheckDeviceReply
// checks the reply's device signature with libsignal.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';

Uint8List hex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

/// Bytes [start], [start]+1, … as the Go generator's fill.
List<int> _fill(int start, [int length = 32]) => [
  for (var i = 0; i < length; i++) (start + i) & 0xff,
];

final ourIdentityPublic = hex(
  '0427a5d75c1471e72fc176011f82968caa76dbd2bd661cd736b6e8834ac58f0e',
);
final accountPublic = hex(
  '79a631eede1bf9c98f12032cdeadd0e7a079398fc786b88cc846ec89af85a51a',
);

/// An iq from the server, id `pair-1`, for device 7 of 61400000000 and
/// LID 123456789012345, platform `smbi`, key index 3.
final pairSuccessFixture = hex(
  '00f80a1906fa0003045a08fc06706169722d311aff051795000001f801f802fc0c706169722d'
  '73756363657373f803f802e6fc960a720a0c0887ad4b10c08df6d7061803122079a631eede1b'
  'f9c98f12032cdeadd0e7a079398fc786b88cc846ec89af85a51a1a40d427343e25f22b48720a'
  '8e9d4d0a8c8a39288d8dadf7111a60f2f41a261cc467436f6f51c28493baee29486cd962cd29'
  'a754895f55e13ce72e0bf2a465f8bf871220e6db8eb578db3b1f0963eb1b236fb98cd5591ee6'
  'e83c52b7d95da56293eaa36bf8034a89fc04736d6269f8053b0cf70007ff8661400000000f76'
  'f70107ff88123456789012345f',
);

/// The pair-device-sign this client answers [pairSuccessFixture] with.
final expectedReplyFixture = hex(
  '00f8081911fa0003041408fc06706169722d31f801f802fc10706169722d6465766963652d73'
  '69676ef801f804e650a2fc920a0c0887ad4b10c08df6d70618031a40d427343e25f22b48720a'
  '8e9d4d0a8c8a39288d8dadf7111a60f2f41a261cc467436f6f51c28493baee29486cd962cd29'
  'a754895f55e13ce72e0bf2a465f8bf872240d4f7c9c9b2c1a7afc6b0b684e98203f464d2ad0e'
  'e2d60c99c5ff7195c59db76ab98745239d3c470ae35d845192d369e03b8547211ded9643e624'
  'ff71f0e21a8f',
);

/// The keys the fixture was made for; another [identitySeed] or [advSecret]
/// gives keys it does not match.
Future<DeviceKeys> fixtureKeys({
  int identitySeed = 0x10,
  int advSecret = 0x70,
}) => DeviceKeys.fromJson(
  JsonObject.of({
    'noisePrivateKey': base64.encode(_fill(0xa0)),
    'identitySeed': base64.encode(_fill(identitySeed)),
    'signedPreKeyId': 1,
    'signedPreKeyPrivateKey': base64.encode(_fill(0xc0)),
    'signedPreKeySignature': base64.encode(_fill(0, 64)),
    'registrationId': 1234,
    'advSecret': base64.encode(_fill(advSecret)),
  }),
);
