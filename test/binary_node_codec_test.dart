import 'dart:io';
import 'dart:typed_data';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:test/test.dart';

// Byte vectors worked out by hand from the wire format: a flags byte, then a
// list (LIST_8 = 248, then its length) of tag, attribute pairs, content.
// Single-byte tokens used: type 4, id 8, to 17, xmlns 22, iq 25, enc 29,
// get 41, s.whatsapp.net 3, g.us 28, lid 118.

Uint8List _encode(Node node) => encodeBinaryNode(node);

void main() {
  group('encode', () {
    test('a bare tag is a one-item list holding a token', () {
      expect(_encode(Node('iq')), [0, 248, 1, 25]);
    });

    test('attributes follow the tag in the order given', () {
      final node = Node(
        'iq',
        attributes: {
          'type': const TextValue('get'),
          'id': const TextValue('x'),
        },
      );
      // 2 pairs + tag = 5; 'x' is raw: BINARY_8 (252), 1, 'x'.
      expect(_encode(node), [0, 248, 5, 25, 4, 41, 8, 252, 1, 0x78]);
    });

    test('a double-byte token is DICTIONARY_n then its index', () {
      final node = Node('iq', attributes: {'type': const TextValue('w:gp2')});
      expect(_encode(node), [0, 248, 3, 25, 4, 236, 32]);
    });

    test('digits pack two to a byte as NIBBLE_8, odd lengths padded', () {
      final node = Node('iq', attributes: {'id': const TextValue('12-3.')});
      // 5 chars -> 3 bytes, odd flag 0x80: 0x83; pairs 1 2, - 3, . pad.
      expect(_encode(node), [0, 248, 3, 25, 8, 255, 0x83, 0x12, 0xa3, 0xbf]);
    });

    test('a packed nibble of 12 reads as a colon', () {
      // 3 chars -> 2 bytes, odd flag: 0x82; pairs 1 2, : pad.
      final bytes = [0, 248, 3, 25, 8, 255, 0x82, 0x12, 0xcf];
      expect(
        decodeBinaryNode(Uint8List.fromList(bytes)),
        Node('iq', attributes: {'id': const TextValue('12:')}),
      );
    });

    test('upper-case hex packs as HEX_8', () {
      final node = Node('iq', attributes: {'id': const TextValue('3EB0')});
      expect(_encode(node), [0, 248, 3, 25, 8, 251, 0x02, 0x3e, 0xb0]);
    });

    test('lower-case hex is raw text, as in both references', () {
      final node = Node('iq', attributes: {'id': const TextValue('3eb0')});
      expect(_encode(node), [0, 248, 3, 25, 8, 252, 4, ...'3eb0'.codeUnits]);
    });

    test('a character just past a packed range makes the text raw', () {
      for (final text in ['3EG', '3E/', '12:', '1/']) {
        final node = Node('iq', attributes: {'id': TextValue(text)});
        expect(encodeBinaryNode(node)[5], 252, reason: text);
      }
    });

    test('empty text is an empty BINARY_8', () {
      final node = Node('iq', attributes: {'id': const TextValue('')});
      expect(_encode(node), [0, 248, 3, 25, 8, 252, 0]);
    });

    test('text with an @ is text, never a JID', () {
      final node = Node('iq', attributes: {'id': const TextValue('a@b')});
      expect(_encode(node), [0, 248, 3, 25, 8, 252, 3, 0x61, 0x40, 0x62]);
    });

    test('128 digits are too many to pack, so they go raw', () {
      final digits = '1' * 128;
      final node = Node('iq', attributes: {'id': TextValue(digits)});
      expect(_encode(node).sublist(5, 7), [252, 128]);
      final packed = Node('iq', attributes: {'id': TextValue('1' * 127)});
      expect(_encode(packed).sublist(5, 7), [255, 64 | 0x80]);
    });

    test('a user@server JID is a JID_PAIR', () {
      final node = Node(
        'iq',
        attributes: {
          'to': const JidValue(UserAtServerJid('123', JidServer.user)),
        },
      );
      expect(_encode(node), [0, 248, 3, 25, 17, 250, 255, 0x82, 0x12, 0x3f, 3]);
    });

    test('a server JID with no user writes LIST_EMPTY for the user', () {
      final node = Node(
        'iq',
        attributes: {
          'to': const JidValue(UserAtServerJid('', JidServer.group)),
        },
      );
      expect(_encode(node), [0, 248, 3, 25, 17, 250, 0, 28]);
    });

    test('a device JID is an AD_JID: domain, device, user', () {
      final node = Node(
        'iq',
        attributes: {'to': JidValue(DeviceJid('61', JidDomain.lid, 7))},
      );
      expect(_encode(node), [0, 248, 3, 25, 17, 247, 1, 7, 255, 0x01, 0x61]);
    });

    test('a Messenger JID is an FB_JID with a 16-bit device', () {
      final node = Node(
        'iq',
        attributes: {'to': JidValue(MessengerDeviceJid('61', 0x0102))},
      );
      // 'msgr' is itself token 204.
      expect(_encode(node), [
        0, 248, 3, 25, 17, //
        246, 255, 0x01, 0x61, 0x01, 0x02, 204,
      ]);
    });

    test('an interop JID is an INTEROP_JID: user, device, integrator', () {
      final node = Node(
        'iq',
        attributes: {'to': JidValue(InteropDeviceJid('61', 3, 0x0405))},
      );
      expect(_encode(node), [
        0, 248, 3, 25, 17, //
        245, 255, 0x01, 0x61, 0, 3, 0x04, 0x05, 252, 7, ...'interop'.codeUnits,
      ]);
    });

    test('content makes the list length even', () {
      final node = Node('enc', content: BytesContent([1, 2, 3]));
      expect(_encode(node), [0, 248, 2, 29, 252, 3, 1, 2, 3]);
    });

    test('bytes of 256 or more take BINARY_20, of 2^20 or more BINARY_32', () {
      final b20 = _encode(
        Node('enc', content: BytesContent(List.filled(256, 9))),
      );
      expect(b20.sublist(4, 8), [253, 0, 1, 0]);
      final b32 = _encode(
        Node('enc', content: BytesContent(List.filled(1 << 20, 9))),
      );
      expect(b32.sublist(4, 9), [254, 0, 0x10, 0, 0]);
    });

    test('children are a list of nodes', () {
      final node = Node(
        'iq',
        content: ChildrenContent([Node('enc'), Node('iq')]),
      );
      expect(_encode(node), [0, 248, 2, 25, 248, 2, 248, 1, 29, 248, 1, 25]);
    });

    test('an empty child list is LIST_EMPTY, not no content', () {
      expect(_encode(Node('iq', content: ChildrenContent([]))), [
        0,
        248,
        2,
        25,
        0,
      ]);
    });

    test('256 children take LIST_16', () {
      final node = Node(
        'iq',
        content: ChildrenContent(List.filled(256, Node('iq'))),
      );
      expect(_encode(node).sublist(4, 7), [249, 1, 0]);
    });

    test('a value as content is written like an attribute value', () {
      expect(
        _encode(Node('iq', content: const ValueContent(TextValue('614')))),
        [0, 248, 2, 25, 255, 0x82, 0x61, 0x4f],
      );
    });
  });

  group('decode', () {
    Node decode(List<int> bytes) => decodeBinaryNode(Uint8List.fromList(bytes));

    test('reads back what was encoded', () {
      final node = Node(
        'iq',
        attributes: {
          'type': const TextValue('get'),
          'id': const TextValue('3EB0ABC'),
          'to': JidValue(DeviceJid('61400000000', JidDomain.whatsapp, 3)),
          'xmlns': const TextValue('w:gp2'),
        },
        content: ChildrenContent([
          Node('enc', content: BytesContent([0, 255, 7])),
          Node('to', content: const ValueContent(TextValue('123'))),
        ]),
      );
      expect(decode(_encode(node)), node);
    });

    test('raw text content comes back as bytes, with the same bytes', () {
      final sent = Node('iq', content: const ValueContent(TextValue('hi')));
      final got = decode(_encode(sent));
      expect(got.content, BytesContent('hi'.codeUnits));
      expect(_encode(got), _encode(sent));
    });

    test('an AD_JID keeps its raw agent byte', () {
      final got = decode([0, 248, 3, 25, 17, 247, 5, 2, 255, 0x01, 0x61]);
      final jid = (got.attributes['to']! as JidValue).jid as DeviceJid;
      expect(jid.domainOrAgentByte, 5);
      expect(jid.server, JidServer.user);
    });

    test('a zlib frame (flags & 2) is inflated first', () {
      final inner = _encode(Node('iq')).sublist(1);
      final frame = [2, ...ZLibCodec().encode(inner)];
      expect(decode(frame), Node('iq'));
    });

    final malformed = <String, List<int>>{
      'empty input': [],
      'only a flags byte': [0],
      'a list cut short': [0, 248, 3, 25, 4],
      'leftover bytes': [0, 248, 1, 25, 25],
      // Followed by a tag and a value, so only the length check refuses it.
      'a zero-length node list': [0, 0, 25, 25],
      'a list tag that is not a list': [0, 25, 25],
      'an empty tag': [0, 248, 1, 252, 0],
      'a JID as the tag': [0, 248, 1, 250, 0, 28],
      'a JID as an attribute name': [0, 248, 3, 25, 250, 0, 28, 4],
      'an unassigned tag byte': [0, 248, 1, 240],
      'a nibble of 13': [0, 248, 3, 25, 8, 255, 0x01, 0xd0],
      'a JID_PAIR with an empty server': [0, 248, 3, 25, 17, 250, 0, 252, 0],
      'an FB_JID whose server is not msgr': [
        0, 248, 3, 25, 17, 246, 252, 1, 0x61, 0, 1, 28, //
      ],
      'bytes longer than the input': [0, 248, 2, 29, 252, 9, 1],
    };
    for (final MapEntry(key: what, value: bytes) in malformed.entries) {
      test('refuses $what', () {
        expect(() => decode(bytes), throwsA(isA<BinaryNodeFormatException>()));
      });
    }
  });

  group('hostile nesting', () {
    Node decode(List<int> bytes) => decodeBinaryNode(Uint8List.fromList(bytes));

    Node chain(int depth) => depth == 1
        ? Node('iq')
        : Node('iq', content: ChildrenContent([chain(depth - 1)]));

    // Each level: a two-item list (tag 25, children), the children a one-item list.
    List<int> rawChain(int depth) => [
      0,
      for (var i = 1; i < depth; i++) ...[248, 2, 25, 248, 1],
      248, 1, 25, //
    ];

    Matcher refusedWith(String message) => throwsA(
      isA<BinaryNodeFormatException>().having(
        (e) => e.message,
        'message',
        contains(message),
      ),
    );

    test('a node at the depth limit decodes', () {
      final node = chain(maxNodeDepth);
      expect(decode(encodeBinaryNode(node)), node);
    });

    test('a node one past the depth limit is refused', () {
      expect(
        () => decode(rawChain(maxNodeDepth + 1)),
        refusedWith('deeper than'),
      );
    });

    test('a million nested nodes are refused, not a stack overflow', () {
      expect(() => decode(rawChain(1000000)), refusedWith('deeper than'));
    });

    for (final (name, byte) in [('JID_PAIR', 250), ('AD_JID', 247)]) {
      test('a $name whose user is a $name, a million deep, is refused', () {
        final link = byte == 250 ? [250] : [247, 0, 0];
        final frame = [
          0,
          248,
          3,
          25,
          17,
          for (var i = 0; i < 1000000; i++) ...link,
        ];
        expect(() => decode(frame), refusedWith('is a JID'));
      });
    }
  });

  group('JIDs that cannot be built', () {
    test('a device byte over 255', () {
      expect(() => DeviceJid('1', JidDomain.whatsapp, 256), throwsRangeError);
    });
    test('an agent byte that names a domain', () {
      expect(() => DeviceJid.withAgent('1', 1, 0), throwsArgumentError);
    });
    test('an empty server', () {
      expect(JidServer.parse(''), isNull);
    });
    test('a known server parses to its constant', () {
      expect(identical(JidServer.parse('g.us'), JidServer.group), isTrue);
    });
  });
}
