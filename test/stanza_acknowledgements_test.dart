import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/stanza_acknowledgements.dart';
import 'package:test/test.dart';

final _group = UserAtServerJid('120363000000000000', JidServer.group);
final _member = DeviceJid('100000000000009', JidDomain.lid, 0);
final _own = DeviceJid('61461488770', JidDomain.whatsapp, 4);

void main() {
  group('acknowledgementOf, as whatsmeow sendAck writes it', () {
    test('copies class, id, from as to, participant, recipient and type', () {
      final ack = acknowledgementOf(
        Node(
          'receipt',
          attributes: {
            'from': JidValue(_group),
            'id': const TextValue('r1'),
            'participant': JidValue(_member),
            'recipient': JidValue(_own),
            'type': const TextValue('read'),
            't': const TextValue('1764000000'),
          },
        ),
      );
      expect(ack.tag, 'ack');
      expect(ack.attributes, {
        'class': const TextValue('receipt'),
        'id': const TextValue('r1'),
        'to': JidValue(_group),
        'participant': JidValue(_member),
        'recipient': JidValue(_own),
        'type': const TextValue('read'),
      });
      expect(ack.content, isNull);
    });

    test("leaves a message's type out", () {
      final ack = acknowledgementOf(
        Node(
          'message',
          attributes: {
            'from': JidValue(_member),
            'id': const TextValue('m1'),
            'type': const TextValue('text'),
          },
        ),
      );
      expect(ack.attributes, {
        'class': const TextValue('message'),
        'id': const TextValue('m1'),
        'to': JidValue(_member),
      });
    });
  });

  group('receiptAcknowledgement', () {
    Node receipt(Map<String, NodeValue> attributes) =>
        Node('receipt', attributes: attributes);

    test('acks a delivery receipt', () {
      final ack = receiptAcknowledgement(
        receipt({'from': JidValue(_member), 'id': const TextValue('r1')}),
      );
      expect(ack?.attributes['class'], const TextValue('receipt'));
    });

    test('leaves a retry receipt for after a resend', () {
      expect(
        receiptAcknowledgement(
          receipt({
            'from': JidValue(_member),
            'id': const TextValue('r2'),
            'type': const TextValue('retry'),
          }),
        ),
        isNull,
      );
    });

    test('has nothing to ack without an id or a sender', () {
      expect(
        receiptAcknowledgement(receipt({'id': const TextValue('r3')})),
        isNull,
      );
      expect(
        receiptAcknowledgement(receipt({'from': JidValue(_member)})),
        isNull,
      );
    });

    test('is null for a stanza that is not a receipt', () {
      expect(
        receiptAcknowledgement(
          Node(
            'notification',
            attributes: {
              'from': JidValue(_member),
              'id': const TextValue('n1'),
            },
          ),
        ),
        isNull,
      );
    });
  });
}
