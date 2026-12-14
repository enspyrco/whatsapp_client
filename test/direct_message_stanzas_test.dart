// Builds the stanza whatsmeow's own prepareMessageNode built for the same
// DM, and decrypts every part whatsmeow encrypted with this package's
// receiver. The vectors come from
// test/whatsmeow_oracle/direct_message_vectors_test.go, run as its header
// says; they hold only keys made for the test.
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/binary/binary_node_codec.dart';
import 'package:is_whatsapp_linked_device/src/binary/jid.dart';
import 'package:is_whatsapp_linked_device/src/binary/node.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/session/direct_message_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/session/message_plaintext.dart';
import 'package:is_whatsapp_linked_device/src/signal/key_agreement.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_wire.dart';
import 'package:is_whatsapp_linked_device/src/session/message_ids.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// `user[:device]@lid` as whatsmeow writes a LID device.
DeviceJid _lidDevice(String text) => switch (text.split(RegExp('[:@]'))) {
  [final user, 'lid'] => DeviceJid(user, JidDomain.lid, 0),
  [final user, final device, 'lid'] => DeviceJid(
    user,
    JidDomain.lid,
    int.parse(device),
  ),
  _ => throw FormatException('not a LID device', text),
};

/// Fixed values in turn, as a [Random] would give them.
final class _Replay implements Random {
  _Replay(this._values);

  final List<int> _values;
  var _next = 0;

  @override
  int nextInt(int max) =>
      RangeError.checkValueInInterval(_values[_next++], 0, max - 1);

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  double nextDouble() => throw UnimplementedError();
}

/// [node] with its attributes as an unordered map, since whatsmeow writes
/// them from a Go map in no fixed order.
/// A list, not a record, so `equals` compares the parts deeply.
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
    File('test/support/direct_message_vectors.json').readAsStringSync(),
  );
  final whatsmeowNode = decodeBinaryNode(_hex(vectors.string('node')));
  final chat = UserAtServerJid('200000000000002', JidServer.lid);
  final account = LinkedAccount(
    phoneNumberJid: DeviceJid('61400000001', JidDomain.whatsapp, 7),
    lid: _lidDevice(vectors.string('ownLid')),
    signedDeviceIdentity: ADVSignedDeviceIdentity.fromBuffer(
      _hex(vectors.string('account')),
    ),
    platform: 'test',
  );
  final plaintexts = directTextPlaintexts(vectors.string('text'), chat);
  final whatsmeowParts = whatsmeowNode.child('participants')!.children;
  final recipients = directMessageRecipients([
    for (final text in vectors.strings('devices')) _lidDevice(text),
  ], account);

  test('the plaintexts are the bytes whatsmeow marshalled', () {
    expect(vectors.string('to'), chat.toString());
    expect(plaintexts.theirs, _hex(vectors.string('theirs')));
    expect(plaintexts.ours, _hex(vectors.string('ours')));
  });

  test('the recipients are the devices whatsmeow wrote a part for', () {
    expect(
      [for (final r in recipients) JidValue(r.device.addressed)],
      [for (final part in whatsmeowParts) part.attributes['jid']],
    );
    expect(
      [for (final r in recipients) r.ownDevice],
      [false, false, true, true],
    );
  });

  test(
    'each part whatsmeow encrypted decrypts here to its plaintext',
    () async {
      final keys = {
        for (final r in vectors.objects('recipients')) r.string('jid'): r,
      };
      for (final (index, recipient) in recipients.indexed) {
        final part = whatsmeowParts[index];
        final key = keys[part.attributes['jid'].toString()]!;
        final enc = part.child('enc')!;
        expect(enc.attributes['type'], const TextValue('pkmsg'));
        final oneTimeId = key.integerOrNull('preKeyId');
        final decrypter = SignalDecrypter(
          identity: await X25519KeyPair.fromPrivateKey(
            _hex(key.string('identityPrivate')),
          ),
          signedPreKeyId: key.integer('signedPreKeyId'),
          signedPreKey: await X25519KeyPair.fromPrivateKey(
            _hex(key.string('signedPreKeyPrivate')),
          ),
          oneTimePreKey: (id) async => id.value == oneTimeId
              ? X25519KeyPair.fromPrivateKey(_hex(key.string('preKeyPrivate')))
              : null,
        );
        final bytes = switch (enc.content) {
          BytesContent(:final bytes) => bytes,
          _ => fail('no ciphertext for ${recipient.device}'),
        };
        final decrypted = await decrypter.decryptPreKeyMessage(
          null,
          PreKeySignalMessage.parse(bytes)!,
        );
        final padding = decrypted.plaintext.last;
        expect(padding, inInclusiveRange(1, 15));
        expect(
          unpadPlaintext(decrypted.plaintext, 2),
          recipient.ownDevice ? plaintexts.ours : plaintexts.theirs,
        );
        expect(
          decrypted.usedPreKey,
          oneTimeId == null ? isNull : PreKeyId.parse(oneTimeId),
        );
      }
    },
  );

  test('the stanza is the one whatsmeow built from the same parts', () {
    final stanza = directTextMessageStanza(
      id: MessageId.parse(vectors.string('id'))!,
      chat: chat,
      phoneNumber: UserAtServerJid('61400000002', JidServer.user),
      account: account,
      parts: [
        for (final (index, recipient) in recipients.indexed)
          (
            device: recipient.device,
            ciphertext: switch (whatsmeowParts[index].child('enc')!.content) {
              BytesContent(:final bytes) => bytes,
              _ => fail('no ciphertext'),
            },
            isPreKeyMessage: true,
          ),
      ],
    );
    expect(_shape(stanza), _shape(whatsmeowNode));
    expect(
      _shape(decodeBinaryNode(encodeBinaryNode(stanza))),
      _shape(whatsmeowNode),
    );
  });

  test('no device identity once every part is a plain message', () {
    final stanza = directTextMessageStanza(
      id: MessageId.parse('x')!,
      chat: chat,
      account: account,
      parts: [
        (
          device: DeviceJid(chat.user, JidDomain.lid, 3),
          ciphertext: Uint8List(1),
          isPreKeyMessage: false,
        ),
      ],
    );
    expect(stanza.child('device-identity'), isNull);
    expect(stanza.attributes['peer_recipient_pn'], isNull);
    final enc = stanza.child('participants')!.child('to')!.child('enc')!;
    expect(enc.attributes['type'], const TextValue('msg'));
  });

  test('the device identity comes once any part is a pre-key message', () {
    final stanza = directTextMessageStanza(
      id: MessageId.parse('x')!,
      chat: chat,
      account: account,
      parts: [
        for (final (device, isPreKeyMessage) in [(0, false), (3, true)])
          (
            device: DeviceJid(chat.user, JidDomain.lid, device),
            ciphertext: Uint8List(1),
            isPreKeyMessage: isPreKeyMessage,
          ),
      ],
    );
    expect(stanza.child('device-identity'), isNotNull);
    expect(
      [
        for (final to in stanza.child('participants')!.children)
          to.child('enc')!.attributes['type'],
      ],
      [const TextValue('msg'), const TextValue('pkmsg')],
    );
  });

  test('a phone number is never the chat', () {
    expect(
      () => directTextMessageStanza(
        id: MessageId.parse('x')!,
        chat: UserAtServerJid('61400000002', JidServer.user),
        account: account,
        parts: const [],
      ),
      throwsArgumentError,
    );
  });

  test('a device of the other person on this account number is theirs', () {
    expect(
      directMessageRecipients([
        DeviceJid(chat.user, JidDomain.lid, 7),
        DeviceJid('61400000001', JidDomain.whatsapp, 7),
        DeviceJid('61400000001', JidDomain.whatsapp, 2),
      ], account),
      [
        (device: DeviceJid(chat.user, JidDomain.lid, 7), ownDevice: false),
        (
          device: DeviceJid('61400000001', JidDomain.whatsapp, 2),
          ownDevice: true,
        ),
      ],
    );
  });

  group('padding', () {
    test('is 1 to 15 bytes, a draw of 0 becoming 15', () {
      final random = _Replay([3, 0, 15]);
      expect(padPlaintext([9], random), [9, 3, 3, 3]);
      expect(padPlaintext([9], random), [9, ...List.filled(15, 15)]);
      expect(padPlaintext([], random), List.filled(15, 15));
    });

    test('comes off again', () {
      final random = Random(1);
      for (var i = 0; i < 64; i++) {
        final plaintext = Uint8List.fromList(utf8.encode('message $i'));
        final padded = padPlaintext(plaintext, random);
        expect(padded.length - plaintext.length, inInclusiveRange(1, 15));
        expect(unpadPlaintext(padded, 2), plaintext);
      }
    });
  });
}
