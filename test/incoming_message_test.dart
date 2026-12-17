import 'dart:typed_data';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/client/incoming_message.dart';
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

Node _message(
  List<Node> children, {
  Jid? participant,
  Jid? from,
  Map<String, NodeValue> extra = const {},
  String tag = 'message',
}) => Node(
  tag,
  attributes: {
    'from': JidValue(from ?? _phone),
    'id': const TextValue('3EB0ABC'),
    'participant': ?(participant == null ? null : JidValue(participant)),
    ...extra,
  },
  content: ChildrenContent(children),
);

final _phoneNumber = DeviceJid('61400000000', JidDomain.whatsapp, 0);
final _contactLid = DeviceJid('204061100000002', JidDomain.lid, 0);
const _contactPhoneNumber = UserAtServerJid('61411111112', JidServer.user);

void main() {
  test('reads a direct message and its encrypted parts in order', () {
    final message = IncomingMessage.parse(
      _message([_enc('pkmsg'), Node('meta'), _enc('msg', v: '3')]),
    )!;
    expect(message.id.value, '3EB0ABC');
    expect(message.sender, _phone);
    expect(message.participant, isNull);
    expect(
      [for (final p in message.parts) (p.kind, p.version)],
      [(EncryptionKind.preKeyMessage, 2), (EncryptionKind.message, 3)],
    );
    expect(message.parts.first.ciphertext, [1, 2]);
    expect(message.unknownParts, 0);
  });

  test('reads <status> and <appdata> stanzas as messages, as whatsmeow '
      'does', () {
    for (final stanza in MessageStanza.values) {
      final message = IncomingMessage.parse(
        _message([_enc('msg')], tag: stanza.wire),
      );
      expect(message?.stanza, stanza);
      expect(message?.parts, hasLength(1));
    }
    expect(IncomingMessage.parse(_message([_enc('msg')], tag: 'call')), isNull);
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

  group('<unavailable>', () {
    Node unavailable(String? type) => Node(
      'unavailable',
      attributes: {'type': ?(type == null ? null : TextValue(type))},
    );

    test('with no <enc>, says why no copy came', () {
      final kinds = [
        for (final type in ['view_once', 'sender_drop', 'bot_fanout', null])
          IncomingMessage.parse(_message([unavailable(type)]))!.unavailable,
      ];
      expect(kinds, [
        UnavailableKind.viewOnce,
        UnavailableKind.senderDrop,
        UnavailableKind.other,
        UnavailableKind.other,
      ]);
    });

    test('beside an <enc>, even one not read here, is not unavailable', () {
      for (final enc in [_enc('msg'), _enc('msmsg')]) {
        final message = IncomingMessage.parse(
          _message([unavailable('view_once'), enc]),
        )!;
        expect(message.unavailable, isNull);
      }
    });

    test('a stanza with neither is not unavailable', () {
      expect(IncomingMessage.parse(_message([]))!.unavailable, isNull);
    });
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

  group('sent-at time', () {
    test('reads t as seconds since the epoch, in UTC', () {
      final message = IncomingMessage.parse(
        _message([], extra: {'t': const TextValue('1795442775')}),
      )!;
      expect(message.sentAt, DateTime.utc(2026, 11, 23, 14, 6, 15));
      expect(message.sentAt!.isUtc, isTrue);
    });

    test('is null with no t, or a t that is not a whole number', () {
      expect(IncomingMessage.parse(_message([]))!.sentAt, isNull);
      expect(
        IncomingMessage.parse(
          _message([], extra: {'t': const TextValue('soon')}),
        )!.sentAt,
        isNull,
      );
    });
  });

  group('addresses in their other form', () {
    test('a LID participant in a group gives its phone number', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _group,
          participant: _phone,
          extra: {
            'participant_pn': JidValue(_phoneNumber),
            'participant_lid': JidValue(_contactLid),
          },
        ),
      )!;
      expect(message.senderInOtherForm, _phoneNumber);
      expect(message.chat, _group);
      expect(message.chatInOtherForm, isNull);
    });

    test('a phone-number participant in a group gives its LID', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _group,
          participant: _phoneNumber,
          extra: {
            'participant_pn': JidValue(_phoneNumber),
            'participant_lid': JidValue(_contactLid),
          },
        ),
      )!;
      expect(message.senderInOtherForm, _contactLid);
    });

    test('a direct message from a LID gives sender_pn, for the chat too', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _contactLid,
          extra: {
            'sender_pn': const JidValue(_contactPhoneNumber),
            'sender_lid': JidValue(_phone),
          },
        ),
      )!;
      expect(message.senderInOtherForm, _contactPhoneNumber);
      expect(message.chat, _contactLid);
      expect(message.chatInOtherForm, _contactPhoneNumber);
    });

    test('a direct message from a phone number gives sender_lid', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _phoneNumber,
          extra: {
            'sender_pn': const JidValue(_contactPhoneNumber),
            'sender_lid': JidValue(_contactLid),
          },
        ),
      )!;
      expect(message.senderInOtherForm, _contactLid);
      expect(message.chatInOtherForm, _contactLid);
    });

    test('a copy from this account gives its recipient in the other form', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _phone,
          extra: {
            'recipient': JidValue(_contactLid),
            'peer_recipient_pn': const JidValue(_contactPhoneNumber),
            'peer_recipient_lid': JidValue(_phone),
            'sender_pn': JidValue(_phoneNumber),
          },
        ),
      )!;
      expect(message.chat, _contactLid);
      expect(message.chatInOtherForm, _contactPhoneNumber);
      expect(message.senderInOtherForm, _phoneNumber);
    });

    test('a copy to a phone-number recipient gives peer_recipient_lid', () {
      final message = IncomingMessage.parse(
        _message(
          [],
          from: _phone,
          extra: {
            'recipient': const JidValue(_contactPhoneNumber),
            'peer_recipient_pn': const JidValue(_contactPhoneNumber),
            'peer_recipient_lid': JidValue(_contactLid),
          },
        ),
      )!;
      expect(message.chatInOtherForm, _contactLid);
    });

    test('none given is null', () {
      final message = IncomingMessage.parse(_message([]))!;
      expect(message.senderInOtherForm, isNull);
      expect(message.chatInOtherForm, isNull);
    });
  });
}
