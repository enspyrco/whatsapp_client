import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/incoming_receipt.dart';
import 'package:test/test.dart';

final _phone = DeviceJid('138633004744783', JidDomain.lid, 0);
final _laptop = DeviceJid('138633004744783', JidDomain.lid, 28);
final _ownPrimary = DeviceJid('100000000000004', JidDomain.lid, 0);
final _group = UserAtServerJid('120363413351492772', JidServer.group);

Node _receipt(Map<String, NodeValue> attributes, [List<Node>? children]) =>
    Node(
      'receipt',
      attributes: attributes,
      content: children == null ? null : ChildrenContent(children),
    );

void main() {
  group('IncomingReceipt.parse, as whatsmeow parseReceipt reads it', () {
    test('a receipt with no type means delivered', () {
      final receipt = IncomingReceipt.parse(
        _receipt({
          'from': JidValue(_laptop),
          'id': const TextValue('3EB019085AD2014AE94A7B'),
          't': const TextValue('1764322259'),
        }),
      )!;
      expect(receipt.kind, ReceiptKind.delivered);
      expect(
        [for (final id in receipt.messageIds) id.value],
        ['3EB019085AD2014AE94A7B'],
      );
      expect(receipt.device, _laptop);
      expect(receipt.participant, isNull);
      expect(receipt.at, DateTime.utc(2025, 11, 28, 9, 30, 59));
    });

    test('a read receipt lists its other messages after the first', () {
      final receipt = IncomingReceipt.parse(
        _receipt(
          {
            'from': JidValue(_phone),
            'id': const TextValue('a'),
            'type': const TextValue('read'),
          },
          [
            Node(
              'list',
              content: ChildrenContent([
                Node('item', attributes: {'id': const TextValue('b')}),
                Node('other', attributes: {'id': const TextValue('x')}),
                Node('item', attributes: {'id': const TextValue('c')}),
              ]),
            ),
          ],
        ),
      )!;
      expect(receipt.kind, ReceiptKind.read);
      expect([for (final id in receipt.messageIds) id.value], ['a', 'b', 'c']);
      expect(receipt.at, isNull);
    });

    test('a list beside another child is not read, as in whatsmeow', () {
      final receipt = IncomingReceipt.parse(
        _receipt(
          {'from': JidValue(_phone), 'id': const TextValue('a')},
          [
            Node(
              'list',
              content: ChildrenContent([
                Node('item', attributes: {'id': const TextValue('b')}),
              ]),
            ),
            Node('extra'),
          ],
        ),
      )!;
      expect([for (final id in receipt.messageIds) id.value], ['a']);
    });

    test('in a group, the participant is the device', () {
      final receipt = IncomingReceipt.parse(
        _receipt({
          'from': JidValue(_group),
          'participant': JidValue(_phone),
          'id': const TextValue('g'),
          'type': const TextValue('inactive'),
        }),
      )!;
      expect(receipt.kind, ReceiptKind.inactive);
      expect(receipt.from, _group);
      expect(receipt.device, _phone);
    });

    test("own device's receipt carries the chat as recipient", () {
      final receipt = IncomingReceipt.parse(
        _receipt({
          'from': JidValue(_ownPrimary),
          'recipient': JidValue(_phone),
          'id': const TextValue('s'),
          'type': const TextValue('sender'),
        }),
      )!;
      expect(receipt.kind, ReceiptKind.sender);
      expect(receipt.recipient, _phone);
    });

    test('every known type reads back as its kind', () {
      for (final kind in ReceiptKind.values) {
        final receipt = IncomingReceipt.parse(
          _receipt({
            'from': JidValue(_phone),
            'id': const TextValue('k'),
            if (kind != ReceiptKind.delivered) 'type': TextValue(kind.wire),
          }),
        );
        expect(receipt?.kind, kind, reason: kind.wire);
      }
    });

    test('is null for a retry, an unknown type, a missing id or sender, a '
        'grouped receipt, or another stanza', () {
      final from = {'from': JidValue(_phone)};
      final id = {'id': const TextValue('n')};
      expect(
        IncomingReceipt.parse(
          _receipt({...from, ...id, 'type': const TextValue('retry')}),
        ),
        isNull,
      );
      expect(
        IncomingReceipt.parse(
          _receipt({...from, ...id, 'type': const TextValue('new-kind')}),
        ),
        isNull,
      );
      expect(IncomingReceipt.parse(_receipt(from)), isNull);
      expect(IncomingReceipt.parse(_receipt(id)), isNull);
      expect(
        IncomingReceipt.parse(
          _receipt({'from': JidValue(_group), ...id}, [Node('participants')]),
        ),
        isNull,
      );
      expect(
        IncomingReceipt.parse(Node('message', attributes: {...from, ...id})),
        isNull,
      );
    });
  });
}
