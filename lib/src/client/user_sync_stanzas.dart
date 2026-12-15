// The usync iq that asks the server about users: which devices each one
// has, and the LID behind a phone number. Read from and written to binary
// nodes here and nowhere else. Ported from whatsmeow 19d6135 user.go
// (usync, GetUserDevices, GetUserInfo, parseDeviceList) and send.go
// (participantListHashV2).
import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../pairing/pairing_stanzas.dart';

/// What a usync asks for, with the mode and context whatsmeow sends it in.
enum UserSyncLookup {
  /// The devices of each user, before sending them a message:
  /// GetUserDevices.
  devices('query', 'message'),

  /// Everything GetUserInfo asks for, the LID behind a phone number among
  /// it. whatsmeow adds a privacy token per user when it holds one.
  userInfo('full', 'background');

  const UserSyncLookup(this.mode, this.context);

  final String mode;
  final String context;

  List<Node> get _queries => switch (this) {
    devices => [_devicesQuery],
    userInfo => [
      Node('business', content: ChildrenContent([Node('verified_name')])),
      Node('status'),
      Node('picture'),
      _devicesQuery,
      Node('lid'),
    ],
  };
}

final _devicesQuery = Node(
  'devices',
  attributes: const {'version': TextValue('2')},
);

/// The children of the usync iq asking [lookup] about [users]. [sessionId]
/// is the `sid`, which whatsmeow draws from the same counter as iq ids.
///
/// Each user must be a phone number or a LID with no device.
List<Node> userSyncRequest(
  UserSyncLookup lookup,
  List<UserAtServerJid> users, {
  required IqId sessionId,
}) => [
  Node(
    'usync',
    attributes: {
      'sid': TextValue(sessionId.wire),
      'mode': TextValue(lookup.mode),
      'last': const TextValue('true'),
      'index': const TextValue('0'),
      'context': TextValue(lookup.context),
    },
    content: ChildrenContent([
      Node('query', content: ChildrenContent(lookup._queries)),
      Node(
        'list',
        content: ChildrenContent([
          for (final user in users)
            Node('user', attributes: {'jid': JidValue(_lookedUp(user))}),
        ]),
      ),
    ]),
  ),
];

UserAtServerJid _lookedUp(UserAtServerJid user) =>
    user.server == JidServer.user || user.server == JidServer.lid
    ? user
    : throw ArgumentError.value(user, 'users', 'is not a phone number or LID');

/// What the server said about one user.
typedef UserSyncEntry = ({
  UserAtServerJid user,

  /// Every device the user has, the primary phone (device 0) among them.
  List<DeviceJid> devices,

  /// The LID behind a phone number, when the reply carries one.
  UserAtServerJid? lid,
});

/// The users in the reply to a [userSyncRequest], or null when it has no
/// `<usync><list>`.
List<UserSyncEntry>? userSyncReplyOf(Node reply) {
  final list = reply.child('usync')?.child('list');
  if (list == null) return null;
  return [
    for (final user in list.children)
      if (_userOf(user) case final jid?)
        (
          user: jid,
          devices: _devicesOf(jid, user.child('devices')),
          lid: _lidOf(user.child('lid')),
        ),
  ];
}

UserAtServerJid? _userOf(Node user) =>
    // wire-ok: the child tag, read where the reply is parsed
    user.tag == 'user' ? _userIn(user.attributes['jid']) : null;

/// The user in `<lid val>`. A JID off the LID server is not a LID, though
/// whatsmeow would take it.
UserAtServerJid? _lidOf(Node? lid) => switch (_userIn(lid?.attributes['val'])) {
  final jid? when jid.server == JidServer.lid => jid,
  _ => null,
};

/// The phone number or LID user in [value], which the server writes either
/// bare or as the user's device 0 (`…:0@lid`). whatsmeow takes either and
/// drops the device where it matters.
UserAtServerJid? _userIn(NodeValue? value) => switch (value) {
  JidValue(jid: final UserAtServerJid jid)
      when jid.server == JidServer.user || jid.server == JidServer.lid =>
    jid,
  JidValue(jid: DeviceJid(device: 0, :final user, :final domain?))
      when domain == JidDomain.whatsapp || domain == JidDomain.lid =>
    UserAtServerJid(user, domain.server),
  JidValue() || TextValue() || null => null,
};

/// parseDeviceList: the `<device-list>` under [devices], skipping any
/// entry without a numeric id.
List<DeviceJid> _devicesOf(UserAtServerJid user, Node? devices) {
  final list = devices?.child('device-list');
  if (list == null) return const [];
  final domain = user.server == JidServer.lid
      ? (plain: JidDomain.lid, hosted: JidDomain.hostedLid)
      : (plain: JidDomain.whatsapp, hosted: JidDomain.hosted);
  return [
    for (final device in list.children)
      // wire-ok: the child tag, read where the reply is parsed
      if (device.tag == 'device')
        if (_deviceIdOf(device) case final id?)
          DeviceJid(
            user.user,
            device.attributes['is_hosted'] == const TextValue('true')
                ? domain.hosted
                : domain.plain,
            id,
          ),
  ];
}

int? _deviceIdOf(Node device) => switch (device.attributes['id']) {
  TextValue(:final text) => switch (int.tryParse(text)) {
    final id? when id >= 0 && id <= 255 => id,
    _ => null,
  },
  JidValue() || null => null,
};

/// participantListHashV2: the `phash` a message carries, so the server can
/// tell when the sender's view of the recipients' devices is stale.
String participantListHash(Iterable<DeviceJid> devices) {
  final names = [for (final device in devices) _adString(device)]..sort();
  final digest = sha256.convert(utf8.encode(names.join())).bytes;
  return '2:${base64.encode(digest.sublist(0, 6))}';
}

/// whatsmeow's JID.ADString, `user.agent:device@server`. whatsmeow keeps a
/// domain byte as the server and an agent of 0; only a true agent byte is
/// written as itself.
String _adString(DeviceJid device) {
  final agent = device.domain == null ? device.domainOrAgentByte : 0;
  return '${device.user}.$agent:${device.device}@${device.server}';
}
