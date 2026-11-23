// The step-5 stanzas, built from fixed keys and compared byte for byte with
// encodings that whatsmeow 19d6135 decoded and found equal to the nodes its
// own uploadPreKeys, getServerPreKeyCount, SetPassive, sendKeepAlive and
// sendKeepAlive build from the same keys. The Go side failed on each of
// three broken versions of these stanzas, so its agreement means something.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/info_queries.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';
import 'package:is_whatsapp_linked_device/src/session/pre_key_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:test/test.dart';

/// 32 bytes counting up from [start], as the Go side's fill().
Uint8List fill(int start, [int length = 32]) =>
    Uint8List.fromList([for (var i = 0; i < length; i++) (start + i) & 0xff]);

Future<DeviceKeys> fixedKeys() => DeviceKeys.fromJson(
  JsonObject.of({
    'noisePrivateKey': base64.encode(fill(0x00)),
    'identitySeed': base64.encode(fill(0x10)),
    'signedPreKeyId': 1,
    'signedPreKeyPrivateKey': base64.encode(fill(0x20)),
    'signedPreKeySignature': base64.encode(fill(0x80, 64)),
    'registrationId': 0x01020304,
    'advSecret': base64.encode(fill(0x70)),
  }),
);

Future<List<OneTimePreKey>> fixedPreKeys() => Future.wait([
  for (final id in [1, 2, 0x010203])
    OneTimePreKey.fromPrivateKey(PreKeyId.parse(id)!, fill(0x30 + id % 7)),
]);

const IqId fixedId = IqId('1.2-3');

String hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// Each stanza with the hex whatsmeow accepted.
Future<Map<String, (Node, String)>> stanzas() async {
  final keys = await fixedKeys();
  final upload = await preKeyUpload(keys, await fixedPreKeys());
  return {
    'upload': (
      infoQuery(
        fixedId,
        InfoQueryNamespace.encrypt,
        InfoQueryType.set,
        children: upload,
      ),
      _upload,
    ),
    'count': (
      infoQuery(
        fixedId,
        InfoQueryNamespace.encrypt,
        InfoQueryType.get,
        children: preKeyCountQuery(),
      ),
      _count,
    ),
    'active': (
      infoQuery(
        fixedId,
        InfoQueryNamespace.passive,
        InfoQueryType.set,
        children: markActive(),
      ),
      _active,
    ),
    'keepalive': (
      infoQuery(fixedId, InfoQueryNamespace.keepAlive, InfoQueryType.get),
      _keepAlive,
    ),
  };
}

const _upload =
    '00f80a1908ff831b2a3f16cb045a11fa0003f805f802adfc0401020304f80204'
    'fc0105f8029cfc200427a5d75c1471e72fc176011f82968caa76dbd2bd661cd7'
    '36b6e8834ac58f0ef80271f803f8029ef802f80208fc03000001f8026cfc205f'
    '09b7f97a40b50220697064b43b27411b07a4aa1fe05370b27519826983d30df8'
    '029ef802f80208fc03000002f8026cfc20e05b1ae322024838095ffdefd86546'
    '8ddb77b14b2dd275175ea0ab4294fa6d7af8029ef802f80208fc03010203f802'
    '6cfc2013b51bb5f21a4c59a71a62f5f82756fc5048be95f75b46fc3f52443a91'
    'a24168f802ec2df803f80208fc03000001f8026cfc20358072d6365880d1aeea'
    '329adf9121383851ed21a28e3b75e965d0d2cd166254f802d4fc408081828384'
    '85868788898a8b8c8d8e8f909192939495969798999a9b9c9d9e9fa0a1a2a3a4'
    'a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebf';
const _count = '00f80a1908ff831b2a3f16cb042911fa0003f801f80141';
const _active = '00f80a1908ff831b2a3f16ec18045a11fa0003f801f801ec01';
const _keepAlive = '00f8091908ff831b2a3f1657042911fa0003';

void main() {
  test('each stanza encodes to the bytes whatsmeow accepted', () async {
    for (final MapEntry(key: name, value: (node, expected))
        in (await stanzas()).entries) {
      expect(hex(encodeBinaryNode(node)), expected, reason: name);
    }
  });
}
