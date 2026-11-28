// Reads a usync reply whatsmeow 19d6135 marshalled, and checks the users,
// devices, LIDs and participant-list hashes against what whatsmeow's own
// parseDeviceList and participantListHashV2 made of the same bytes. The
// vectors come from test/whatsmeow_oracle/user_sync_vectors_test.go, run as
// its header says.
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/session/user_sync_stanzas.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

UserAtServerJid? _jid(String text) {
  if (text.isEmpty) return null;
  final [user, server] = text.split('@');
  return UserAtServerJid(user, JidServer.parse(server)!);
}

DeviceJid _device(JsonObject vector) {
  final user = vector.string('user');
  final agent = vector.integer('rawAgent');
  final device = vector.integer('device');
  final domain = switch (JidServer.parse(vector.string('server'))) {
    JidServer.lid => JidDomain.lid,
    JidServer.hosted => JidDomain.hosted,
    JidServer.hostedLid => JidDomain.hostedLid,
    _ => JidDomain.whatsapp,
  };
  return agent == 0
      ? DeviceJid(user, domain, device)
      : DeviceJid.withAgent(user, agent, device);
}

void main() {
  final vectors = JsonObject.decode(
    File('test/support/user_sync_vectors.json').readAsStringSync(),
  );
  final reply = decodeBinaryNode(_hex(vectors.string('reply')));
  final expected = vectors.objects('users');

  test('reads every user whatsmeow reads, in order', () {
    final users = userSyncReplyOf(reply)!;
    expect(users.map((u) => u.user), [
      for (final user in expected) _jid(user.string('jid')),
    ]);
  });

  test('reads each user\'s devices and LID as whatsmeow does', () {
    final users = userSyncReplyOf(reply)!;
    for (final (i, user) in users.indexed) {
      final want = expected[i];
      expect(user.devices, [
        for (final device in want.objects('devices')) _device(device),
      ], reason: '${user.user}');
      // whatsmeow takes any JID as the LID; here one off the LID server is
      // refused, since it would become an address to send to.
      final lid = _jid(want.string('lid'));
      expect(
        user.lid,
        lid?.server == JidServer.lid ? lid : null,
        reason: '${user.user}',
      );
    }
  });

  test('hashes each device list as participantListHashV2', () {
    final users = userSyncReplyOf(reply)!;
    for (final (i, user) in users.indexed) {
      expect(
        participantListHash(user.devices),
        expected[i].string('phash'),
        reason: '${user.user}',
      );
    }
    expect(
      participantListHash([for (final user in users) ...user.devices]),
      vectors.string('phash'),
    );
    expect(participantListHash(const []), vectors.string('emptyHash'));
  });

  // The live server names a LID user, and the LID behind a phone number, as
  // device 0 written as an AD_JID (`…:0@lid`). whatsmeow never writes that
  // form, so the vectors cannot hold it; this is the shape seen on 28 Nov.
  test('reads users and LIDs the server writes as device 0', () {
    Node user(Jid jid, List<Node> children) => Node(
      'user',
      attributes: {'jid': JidValue(jid)},
      content: ChildrenContent(children),
    );
    final devices = Node(
      'devices',
      content: ChildrenContent([
        Node(
          'device-list',
          content: ChildrenContent([
            Node('device', attributes: const {'id': TextValue('0')}),
            Node(
              'device',
              attributes: const {
                'id': TextValue('4'),
                'key-index': TextValue('1'),
              },
            ),
          ]),
        ),
      ]),
    );
    final reply = Node(
      'iq',
      content: ChildrenContent([
        Node(
          'usync',
          content: ChildrenContent([
            Node(
              'list',
              content: ChildrenContent([
                user(const UserAtServerJid('61400000001', JidServer.user), [
                  devices,
                  Node(
                    'lid',
                    attributes: {
                      'country_code': const TextValue('AU'),
                      'val': JidValue(
                        DeviceJid('123456789012345', JidDomain.lid, 0),
                      ),
                    },
                  ),
                ]),
                user(DeviceJid('123456789012345', JidDomain.lid, 0), [devices]),
                // A device other than 0 does not name a user.
                user(DeviceJid('123456789012345', JidDomain.lid, 4), [devices]),
              ]),
            ),
          ]),
        ),
      ]),
    );
    const lid = UserAtServerJid('123456789012345', JidServer.lid);
    final [phone, lidUser] = userSyncReplyOf(reply)!;
    expect(phone.lid, lid);
    expect(lidUser.user, lid);
    expect(lidUser.devices, [
      DeviceJid(lid.user, JidDomain.lid, 0),
      DeviceJid(lid.user, JidDomain.lid, 4),
    ]);
  });

  test('a reply with no usync list is not a reply', () {
    expect(userSyncReplyOf(Node('iq')), isNull);
    expect(
      userSyncReplyOf(Node('iq', content: ChildrenContent([Node('usync')]))),
      isNull,
    );
  });

  group('the request', () {
    const phone = UserAtServerJid('61400000001', JidServer.user);
    const lid = UserAtServerJid('123456789012345', JidServer.lid);

    Node request(UserSyncLookup lookup, List<Node> queries) => Node(
      'usync',
      attributes: const {
        'sid': TextValue('1.2-3'),
        'mode': TextValue('?'),
        'last': TextValue('true'),
        'index': TextValue('0'),
        'context': TextValue('?'),
      },
      content: ChildrenContent([
        Node('query', content: ChildrenContent(queries)),
        Node(
          'list',
          content: ChildrenContent([
            Node('user', attributes: const {'jid': JidValue(phone)}),
            Node('user', attributes: const {'jid': JidValue(lid)}),
          ]),
        ),
      ]),
    );

    Node withMode(Node node, String mode, String context) => Node(
      node.tag,
      attributes: {
        ...node.attributes,
        'mode': TextValue(mode),
        'context': TextValue(context),
      },
      content: node.content,
    );

    final devices = Node(
      'devices',
      attributes: const {'version': TextValue('2')},
    );

    test('for devices is GetUserDevices\' usync', () {
      expect(
        userSyncRequest(UserSyncLookup.devices, const [
          phone,
          lid,
        ], sessionId: const IqId('1.2-3')),
        [
          withMode(
            request(UserSyncLookup.devices, [devices]),
            'query',
            'message',
          ),
        ],
      );
    });

    test('for user info is GetUserInfo\'s usync, with no privacy token', () {
      expect(
        userSyncRequest(UserSyncLookup.userInfo, const [
          phone,
          lid,
        ], sessionId: const IqId('1.2-3')),
        [
          withMode(
            request(UserSyncLookup.userInfo, [
              Node(
                'business',
                content: ChildrenContent([Node('verified_name')]),
              ),
              Node('status'),
              Node('picture'),
              devices,
              Node('lid'),
            ]),
            'full',
            'background',
          ),
        ],
      );
    });

    test('refuses a device or a group', () {
      for (final jid in [
        const UserAtServerJid('1203630', JidServer.group),
        const UserAtServerJid('61400000001', JidServer.legacyUser),
      ]) {
        expect(
          () => userSyncRequest(UserSyncLookup.devices, [
            jid,
          ], sessionId: const IqId('1')),
          throwsArgumentError,
        );
      }
    });
  });
}
