// The iq that fetches other devices' pre-key bundles, the keys a sender
// needs to start a Signal session with a device it has never written to.
// Read from and written to binary nodes here and nowhere else. Ported from
// whatsmeow 19d6135 prekeys.go (fetchPreKeys, nodeToPreKeyBundle,
// nodeToPreKey).
import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';
import '../signal/one_time_pre_keys.dart';
import '../signal/signal_encrypter.dart';

/// The children of the `encrypt` iq that asks for [devices]' bundles.
List<Node> preKeyBundleRequest(List<DeviceJid> devices) => [
  Node(
    'key',
    content: ChildrenContent([
      for (final device in devices)
        Node(
          'user',
          attributes: {
            'jid': JidValue(device.addressed),
            'reason': const TextValue('identity'),
          },
        ),
    ]),
  ),
];

/// Why a device's bundle cannot be used.
enum PreKeyBundleProblem {
  /// The server sent an `<error>` for the device.
  serverError,

  /// A part is missing or the wrong length.
  malformed,

  /// The signed pre-key is not signed by the identity key.
  badSignature,
}

/// What the reply said about one device.
sealed class FetchedPreKeyBundle {
  const FetchedPreKeyBundle(this.device);

  final DeviceJid device;
}

final class PreKeyBundleFetched extends FetchedPreKeyBundle {
  const PreKeyBundleFetched(super.device, this.bundle);

  final PreKeyBundle bundle;
}

final class PreKeyBundleRefused extends FetchedPreKeyBundle {
  const PreKeyBundleRefused(super.device, this.problem, this.detail);

  final PreKeyBundleProblem problem;

  /// For a log: which part, or the server's error.
  final String detail;
}

/// Each device in the reply to a [preKeyBundleRequest], or null when the
/// reply has no `<list>`. The signed pre-key's signature is checked here,
/// where whatsmeow leaves it to libsignal's session builder.
Future<List<FetchedPreKeyBundle>?> preKeyBundlesOf(Node reply) async {
  final list = reply.child('list');
  if (list == null) return null;
  return [
    for (final user in list.children)
      // wire-ok: the child tag, read where the reply is parsed
      if (user.tag == 'user')
        if (deviceIn(user.attributes['jid']) case final device?)
          await preKeyBundleIn(device, user),
  ];
}

/// The device [value] names; device 0 may come as a plain pair.
DeviceJid? deviceIn(NodeValue? value) => switch (value) {
  JidValue(jid: final DeviceJid device) => device,
  JidValue(jid: UserAtServerJid(:final user, server: JidServer.user)) =>
    DeviceJid(user, JidDomain.whatsapp, 0),
  JidValue(jid: UserAtServerJid(:final user, server: JidServer.lid)) =>
    DeviceJid(user, JidDomain.lid, 0),
  JidValue() || TextValue() || null => null,
};

/// [device]'s bundle in [user], a `<user>` in the server's reply or a retry
/// receipt, which carries the same children.
Future<FetchedPreKeyBundle> preKeyBundleIn(DeviceJid device, Node user) async {
  PreKeyBundleRefused malformed(String part) =>
      PreKeyBundleRefused(device, PreKeyBundleProblem.malformed, part);

  if (user.child('error') case final error?) {
    return PreKeyBundleRefused(
      device,
      PreKeyBundleProblem.serverError,
      '$error',
    );
  }
  final registration = _bytes(user.child('registration'), 4);
  if (registration == null) return malformed('registration');
  final keys = user.child('keys') ?? user;
  final identity = _bytes(keys.child('identity'), 32);
  if (identity == null) return malformed('identity');
  ({PreKeyId id, Uint8List key})? oneTimePreKey;
  if (keys.child('key') case final key?) {
    final (:id, :value, signature: _) = _preKeyOf(key, signed: false);
    final preKeyId = id == null ? null : PreKeyId.parse(id);
    if (preKeyId == null || value == null) return malformed('key');
    oneTimePreKey = (id: preKeyId, key: value);
  }
  final (:id, :value, :signature) = _preKeyOf(keys.child('skey'), signed: true);
  if (id == null || value == null || signature == null) {
    return malformed('skey');
  }
  final bundle = await PreKeyBundle.verify(
    registrationId: ByteData.sublistView(registration).getUint32(0),
    identityKey: identity,
    signedPreKeyId: id,
    signedPreKey: value,
    signature: signature,
    oneTimePreKey: oneTimePreKey,
  );
  return bundle == null
      ? PreKeyBundleRefused(
          device,
          PreKeyBundleProblem.badSignature,
          'signed pre-key $id',
        )
      : PreKeyBundleFetched(device, bundle);
}

/// nodeToPreKey: a three-byte id and a 32-byte value, and for a signed
/// pre-key a 64-byte signature; each null when absent or the wrong length.
({int? id, Uint8List? value, Uint8List? signature}) _preKeyOf(
  Node? node, {
  required bool signed,
}) {
  final id = _bytes(node?.child('id'), 3);
  return (
    id: id == null ? null : id[0] << 16 | id[1] << 8 | id[2],
    value: _bytes(node?.child('value'), 32),
    signature: signed ? _bytes(node?.child('signature'), 64) : null,
  );
}

/// [node]'s bytes when there are exactly [length] of them.
Uint8List? _bytes(Node? node, int length) => switch (node?.content) {
  BytesContent(:final bytes) when bytes.length == length => bytes,
  BytesContent() || ChildrenContent() || ValueContent() || null => null,
};
