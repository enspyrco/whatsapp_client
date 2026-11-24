// The stanzas that keep the server stocked with this device's pre-keys and
// mark the device active, read from and written to binary nodes here and
// nowhere else. Ported from whatsmeow 19d6135 prekeys.go, notification.go
// and connectionevents.go.
import 'dart:typed_data';

import '../binary/node.dart';
import '../pairing/pairing_stanzas.dart';
import '../registration/registration.dart';
import '../signal/one_time_pre_keys.dart';

/// How many keys an ordinary upload sends: whatsmeow's WantedPreKeyCount.
const int preKeyBatchSize = 50;

/// How many keys the first upload sends, when neither this device nor the
/// server holds any: a newly linked device is new to every contact at once.
const int firstPreKeyBatchSize = 812;

/// Below this many keys on the server, upload more: MinPreKeyCount.
const int preKeyRefillBelow = 5;

/// libsignal's type byte for a Curve25519 public key.
const int _djbType = 0x05;

/// The children of the iq that asks how many pre-keys the server holds.
List<Node> preKeyCountQuery() => [Node('count')];

/// The count in the reply to [preKeyCountQuery], or null when it has none.
int? preKeyCountOf(Node reply) =>
    switch (reply.child('count')?.attributes['value']) {
      TextValue(:final text) => int.tryParse(text),
      JidValue() || null => null,
    };

/// The children of the iq that uploads [batch] with the signed pre-key from
/// [keys].
Future<List<Node>> preKeyUpload(
  DeviceKeys keys,
  List<OneTimePreKey> batch,
) async {
  final registrationId = ByteData(4)..setUint32(0, keys.registrationId);
  final signedId =
      PreKeyId.parse(keys.signedPreKeyId) ??
      (throw StateError(
        'signed pre-key id ${keys.signedPreKeyId} is out of range',
      ));
  return [
    Node(
      'registration',
      content: BytesContent(registrationId.buffer.asUint8List()),
    ),
    Node('type', content: BytesContent([_djbType])),
    Node('identity', content: BytesContent(keys.identity.publicKey)),
    Node(
      'list',
      content: ChildrenContent([
        for (final key in batch) _preKey('key', key.id, key.publicKey),
      ]),
    ),
    _preKey(
      'skey',
      signedId,
      (await keys.signedPreKey.extractPublicKey()).bytes,
      signature: keys.signedPreKeySignature,
    ),
  ];
}

Node _preKey(
  String tag,
  PreKeyId id,
  List<int> publicKey, {
  List<int>? signature,
}) => Node(
  tag,
  content: ChildrenContent([
    Node('id', content: BytesContent(id.wire)),
    Node('value', content: BytesContent(publicKey)),
    if (signature != null) Node('signature', content: BytesContent(signature)),
  ]),
);

/// The children of the iq that tells the server this device is active, so
/// it sends what a passive login holds back.
List<Node> markActive() => [Node('active')];

/// A notification from the server that this connection must acknowledge.
final class ServerNotification {
  const ServerNotification._(this.node, this.preKeysLeft);

  final Node node;

  /// For an `encrypt` notification from the server itself: how many
  /// pre-keys it still holds. Null for every other notification.
  final int? preKeysLeft;

  /// The notification [node] is, or null when it is not one.
  static ServerNotification? parse(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'notification') return null;
    final fromServer = node.attributes['from'] == const JidValue(serverJid);
    final isEncrypt = node.attributes['type'] == const TextValue('encrypt');
    return ServerNotification._(
      node,
      fromServer && isEncrypt ? preKeyCountOf(node) : null,
    );
  }

  /// The ack whatsmeow's sendAck writes for it: same class, id and type,
  /// back to whoever sent it.
  Node acknowledgement() => Node(
    'ack',
    attributes: {
      'class': TextValue(node.tag),
      'id': ?node.attributes['id'],
      'to': ?node.attributes['from'],
      'participant': ?node.attributes['participant'],
      'recipient': ?node.attributes['recipient'],
      'type': ?node.attributes['type'],
    },
  );
}
