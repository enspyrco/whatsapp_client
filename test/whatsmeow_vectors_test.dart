// Bytes from whatsmeow's binary.Marshal (commit 19d6135), for the JID forms
// Baileys cannot encode. Each node has at most one attribute, since
// whatsmeow writes attributes in Go map order.
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:test/test.dart';

Node _to(Jid jid) => Node('iq', attributes: {'to': JidValue(jid)});

final _vectors = <String, (Node, String)>{
  'FB_JID': (_to(MessengerDeviceJid('61', 0x0102)), '00f8031911f6ff01610102cc'),
  'INTEROP_JID': (
    _to(InteropDeviceJid('61', 3, 0x0405)),
    '00f8031911f5ff016100030405fc07696e7465726f70',
  ),
  'AD_JID on lid': (
    _to(DeviceJid('61', JidDomain.lid, 7)),
    '00f8031911f70107ff0161',
  ),
  'AD_JID on hosted, device 0': (
    _to(DeviceJid('61', JidDomain.hosted, 0)),
    '00f8031911f78000ff0161',
  ),
  'JID_PAIR': (
    _to(const UserAtServerJid('61400000000', JidServer.user)),
    '00f8031911faff8661400000000f03',
  ),
  'JID_PAIR with no user': (
    _to(const UserAtServerJid('', JidServer.group)),
    '00f8031911fa001c',
  ),
  'children': (
    Node(
      'iq',
      content: ChildrenContent([
        Node('ping'),
        Node('enc', content: BytesContent([1, 2, 3])),
      ]),
    ),
    '00f80219f802f80156f8021dfc03010203',
  ),
};

void main() {
  for (final MapEntry(key: what, value: (node, hex)) in _vectors.entries) {
    test('$what encodes as whatsmeow does', () {
      expect(_hex(encodeBinaryNode(node)), hex);
    });
    test('$what decodes from whatsmeow', () {
      expect(decodeBinaryNode(_bytes(hex)), node);
    });
  }
}

String _hex(List<int> bytes) =>
    [for (final b in bytes) b.toRadixString(16).padLeft(2, '0')].join();

Uint8List _bytes(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);
