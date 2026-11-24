import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/incoming_message.dart';
import 'package:test/test.dart';

final _phone = DeviceJid('100000000000004', JidDomain.lid, 0);
const _group = UserAtServerJid('120363000000000000', JidServer.group);

Node _enc(String type, {String? v = '2', List<int>? bytes = const [1, 2]}) =>
    Node(
      'enc',
      attributes: {
        'type': TextValue(type),
        'v': ?(v == null ? null : TextValue(v)),
      },
      content: bytes == null ? null : BytesContent(Uint8List.fromList(bytes)),
    );

Node _message(List<Node> children, {Jid? participant, Jid? from}) => Node(
  'message',
  attributes: {
    'from': JidValue(from ?? _phone),
    'id': const TextValue('3EB0ABC'),
    'participant': ?(participant == null ? null : JidValue(participant)),
  },
  content: ChildrenContent(children),
);

void main() {
  test('reads a direct message and its encrypted parts in order', () {
    final message = IncomingMessage.parse(
      _message([_enc('pkmsg'), Node('meta'), _enc('msg', v: '3')]),
    )!;
    expect(message.id, '3EB0ABC');
    expect(message.sender, _phone);
    expect(message.participant, isNull);
    expect(
      [for (final p in message.parts) (p.kind, p.version)],
      [(EncryptionKind.preKeyMessage, 2), (EncryptionKind.message, 3)],
    );
    expect(message.parts.first.ciphertext, [1, 2]);
    expect(message.unknownParts, 0);
  });

  test('a group message was encrypted by its participant', () {
    final message = IncomingMessage.parse(
      _message([_enc('skmsg')], from: _group, participant: _phone),
    )!;
    expect(message.from, _group);
    expect(message.sender, _phone);
  });

  test('counts parts it cannot read instead of dropping them silently', () {
    final message = IncomingMessage.parse(
      _message([
        _enc('msmsg'),
        _enc('msg', v: null),
        _enc('msg', v: 'two'),
        _enc('msg', bytes: null),
      ]),
    )!;
    expect(message.parts, isEmpty);
    expect(message.unknownParts, 4);
  });

  test('is not a message without the tag, an id or a sender', () {
    expect(IncomingMessage.parse(Node('notification')), isNull);
    expect(
      IncomingMessage.parse(
        Node('message', attributes: {'id': const TextValue('x')}),
      ),
      isNull,
    );
    expect(
      IncomingMessage.parse(
        Node('message', attributes: {'from': JidValue(_phone)}),
      ),
      isNull,
    );
  });
}
