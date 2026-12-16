// Builds the stanza whatsmeow c9d56b9 built for the same group text, and
// reads what it sent as each member's device would: the direct part gives
// the sender key, which opens the text. The vectors come from
// test/whatsmeow_oracle/group_message_vectors_test.go, run as its header
// says; they hold only keys made for the test.
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/client/group_message_stanzas.dart';
import 'package:whatsapp_client/src/client/message_ids.dart';
import 'package:whatsapp_client/src/client/message_plaintext.dart';
import 'package:whatsapp_client/src/pairing/account.dart';
import 'package:whatsapp_client/src/proto/waAdv/WAAdv.pb.dart';
import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:whatsapp_client/src/signal/key_agreement.dart';
import 'package:whatsapp_client/src/signal/sender_keys.dart';
import 'package:whatsapp_client/src/signal/signal_decrypter.dart';
import 'package:whatsapp_client/src/signal/signal_wire.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

DeviceJid _device(JsonObject json) => DeviceJid(
  json.string('user'),
  JidDomain.values.firstWhere(
    (domain) => domain.server.wire == json.string('server'),
  ),
  json.integer('device'),
);

Uint8List _bytesIn(Node enc) => switch (enc.content) {
  BytesContent(:final bytes) => bytes,
  ChildrenContent() || ValueContent() || null => fail('no ciphertext'),
};

/// [node] with its attributes as an unordered map, since whatsmeow writes
/// them from a Go map in no fixed order.
List<Object?> _shape(Node node) => [
  node.tag,
  {for (final MapEntry(:key, :value) in node.attributes.entries) key: value},
  switch (node.content) {
    ChildrenContent(:final children) => [for (final c in children) _shape(c)],
    final content => content,
  },
];

void main() {
  final vectors = JsonObject.decode(
    File('test/support/group_message_vectors.json').readAsStringSync(),
  );
  final whatsmeowNode = decodeBinaryNode(_hex(vectors.string('node')));
  final group = UserAtServerJid('120363000000000000', JidServer.group);
  final account = Account(
    phoneNumberJid: DeviceJid('61400000001', JidDomain.whatsapp, 7),
    lid: _device(vectors.object('ownLid')),
    signedDeviceIdentity: ADVSignedDeviceIdentity.fromBuffer(
      _hex(vectors.string('account')),
    ),
    platform: 'test',
  );
  final devices = groupDevices(vectors.objects('listed').map(_device));
  final parts = whatsmeowNode.child('participants')!.children;
  final ciphertext = _bytesIn(whatsmeowNode.child('enc')!);

  test('the plaintexts are the bytes whatsmeow marshalled', () {
    expect('$group', vectors.string('group'));
    expect(
      groupTextPlaintext(vectors.string('text')),
      _hex(vectors.string('plaintext')),
    );
    expect(
      senderKeyPlaintext(group, _hex(vectors.string('distribution'))),
      _hex(vectors.string('keyPlaintext')),
    );
  });

  test('the stanza is the one whatsmeow built from the same parts', () {
    final others = [
      for (final device in devices)
        if (device != account.lid) device,
    ];
    expect(
      [for (final device in others) JidValue(device.addressed)],
      [for (final part in parts) part.attributes['jid']],
    );
    final stanza = groupTextMessageStanza(
      id: MessageId.parse(vectors.string('id'))!,
      group: group,
      keyParts: [
        for (final (i, device) in others.indexed)
          (
            device: device,
            ciphertext: _bytesIn(parts[i].child('enc')!),
            isPreKeyMessage: true,
          ),
      ],
      ciphertext: ciphertext,
      devices: devices,
      account: account,
    );
    expect(_shape(stanza), _shape(whatsmeowNode));
  });

  test('every part whatsmeow encrypted gives the key that opens its '
      'text', () async {
    final recipients = vectors.objects('recipients');
    expect(recipients, hasLength(parts.length));
    for (final (i, recipient) in recipients.indexed) {
      final decrypter = SignalDecrypter(
        identity: await X25519KeyPair.fromPrivateKey(
          _hex(recipient.string('identityPrivate')),
        ),
        signedPreKeyId: recipient.integer('signedPreKeyId'),
        signedPreKey: await X25519KeyPair.fromPrivateKey(
          _hex(recipient.string('signedPreKeyPrivate')),
        ),
        oneTimePreKey: (_) async => null,
      );
      final direct = await decrypter.decryptPreKeyMessage(
        null,
        PreKeySignalMessage.parse(_bytesIn(parts[i].child('enc')!))!,
      );
      final message = e2e.Message.fromBuffer(
        unpadPlaintext(direct.plaintext, 2)!,
      );
      final given = message.senderKeyDistributionMessage;
      expect(given.groupID, '$group');
      final record = SenderKeyRecord.empty.withDistribution(
        SenderKeyDistribution.parse(given.axolotlSenderKeyDistributionMessage)!,
      );
      final text = await record.decrypt(SenderKeyMessage.parse(ciphertext)!);
      expect(
        e2e.Message.fromBuffer(unpadPlaintext(text.plaintext, 2)!).conversation,
        vectors.string('text'),
      );
    }
  });
}
