import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/client/incoming_receipt.dart';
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

/// The one receipt in [node], or null when it holds none.
IncomingReceipt? _parse(Node node) {
  final receipts = IncomingReceipt.parse(node);
  expect(receipts.length, lessThan(2));
  return receipts.firstOrNull;
}

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// [jid] as whatsmeow prints it, which leaves out device 0.
String _printed(Jid jid) => switch (jid) {
  DeviceJid() => '${jid.addressed}',
  UserAtServerJid() || MessengerDeviceJid() || InteropDeviceJid() => '$jid',
};

void main() {
  group('IncomingReceipt.parse, as whatsmeow parseReceipt reads it', () {
    test('a receipt with no type means delivered', () {
      final receipt = _parse(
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
      final receipt = _parse(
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
      final receipt = _parse(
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
      final receipt = _parse(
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
      final receipt = _parse(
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
        final receipt = _parse(
          _receipt({
            'from': JidValue(_phone),
            'id': const TextValue('k'),
            if (kind != ReceiptKind.delivered) 'type': TextValue(kind.wire),
          }),
        );
        expect(receipt?.kind, kind, reason: kind.wire);
      }
    });

    test('is none for a retry, an unknown type, a missing id or sender, a '
        'group with nobody in it, or another stanza', () {
      final from = {'from': JidValue(_phone)};
      final id = {'id': const TextValue('n')};
      expect(
        _parse(_receipt({...from, ...id, 'type': const TextValue('retry')})),
        isNull,
      );
      expect(
        _parse(_receipt({...from, ...id, 'type': const TextValue('new-kind')})),
        isNull,
      );
      expect(_parse(_receipt(from)), isNull);
      expect(_parse(_receipt(id)), isNull);
      expect(
        _parse(
          _receipt({'from': JidValue(_group), ...id}, [Node('participants')]),
        ),
        isNull,
      );
      expect(_parse(Node('message', attributes: {...from, ...id})), isNull);
    });
  });

  group('a group\'s receipts sent together, as whatsmeow dispatches them', () {
    final vectors = JsonObject.decode(
      File('test/support/grouped_receipt_vectors.json').readAsStringSync(),
    );
    for (final vector in vectors.objects('stanzas')) {
      test(vector.string('name'), () {
        final receipts = IncomingReceipt.parse(
          decodeBinaryNode(_hex(vector.string('node'))),
        );
        expect(
          [
            for (final receipt in receipts)
              [
                receipt.kind.wire,
                '${receipt.from}',
                _printed(receipt.device),
                [for (final id in receipt.messageIds) id.value],
                receipt.at!.millisecondsSinceEpoch ~/ 1000,
              ],
          ],
          [
            for (final receipt in vector.objects('receipts'))
              [
                receipt.string('type'),
                receipt.string('chat'),
                receipt.string('sender'),
                receipt.strings('ids'),
                receipt.integer('seconds'),
              ],
          ],
        );
      });
    }

    test('one of a kind not known here is left out, the rest are read', () {
      Node user(Jid jid, String type) => Node(
        'user',
        attributes: {
          'jid': JidValue(jid),
          't': const TextValue('1795442801'),
          'type': TextValue(type),
        },
      );
      final receipts = IncomingReceipt.parse(
        _receipt(
          {'from': JidValue(_group), 'id': const TextValue('g')},
          [
            Node(
              'participants',
              attributes: const {'key': TextValue('3EB0AA')},
              content: ChildrenContent([
                user(_phone, 'new-kind'),
                user(_laptop, 'read'),
              ]),
            ),
          ],
        ),
      );
      expect([for (final receipt in receipts) receipt.device], [_laptop]);
    });
  });
}
