import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_docking_station_api/is_docking_station_api.dart'
    show RelayedEvent;
import 'package:is_logbook_client/is_logbook_client.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:is_whatsapp_linked_device/src/relay/linked_entry_recording.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_entries.dart';
import 'package:is_whatsapp_linked_device/src/session/received_message.dart';
import 'package:is_whatsapp_linked_device_api/is_whatsapp_linked_device_api.dart';
import 'package:test/test.dart';

final _sentAt = DateTime.utc(2026, 11, 29, 2, 28, 7);

final _account = LinkedAccount(
  phoneNumberJid: DeviceJid('61400000000', JidDomain.whatsapp, 4),
  lid: DeviceJid('100000000000004', JidDomain.lid, 4),
  signedDeviceIdentity: ADVSignedDeviceIdentity()
    ..details = [1]
    ..accountSignatureKey = List.filled(32, 1)
    ..accountSignature = List.filled(64, 2)
    ..deviceSignature = List.filled(64, 3),
  platform: 'android',
);

ReceivedMessage _received(
  e2e.Message message, {
  bool fromThisAccount = false,
  bool noSentAt = false,
  int part = 0,
}) => ReceivedMessage(
  id: '3EB0ABC',
  chat: const UserAtServerJid('120363000000000000', JidServer.group),
  sender: DeviceJid('204061100000001', JidDomain.lid, 2),
  fromThisAccount: fromThisAccount,
  part: part,
  content: E2EContent(message),
  sentAt: noSentAt ? null : _sentAt,
  chatInOtherForm: null,
  senderInOtherForm: null,
);

e2e.Message _text(String text) => e2e.Message()..conversation = text;

/// A writer that keeps what it was sent and answers [answer] for it.
final class _FakeWriter {
  _FakeWriter([this.answer = _written]);

  final WriteResult Function(ObjectId sent) answer;
  final sent = <(Kind, Uint8List)>[];

  static WriteResult _written(ObjectId sent) => Written(sent);

  Future<WriteResult> write(Kind kind, List<int> body) async {
    final bytes = Uint8List.fromList(body);
    sent.add((kind, bytes));
    return answer(ObjectId.of(bytes));
  }
}

void main() {
  test('a text message is one entry the docking station reads back', () async {
    final writer = _FakeWriter();
    final recording = await recordReceivedPart(
      _received(_text('hello')),
      _account,
      writer.write,
    );

    expect(writer.sent, hasLength(1));
    final (kind, body) = writer.sent.single;
    expect(kind, Kind.parse('whatsapp-linked-event'));
    final event = RelayedEvent.read(ObjectId.of(body), kind, body);
    expect(event, isNotNull);
    expect(event!.source, whatsappLinked);
    expect(event.at, _sentAt);
    final entry = LinkedEntry.fromJson(
      JsonObject.decode(utf8.decode(event.bytes)),
    );
    expect(entry, isA<LinkedMessage>());
    expect(
      jsonEncode(entry.toJson()),
      jsonEncode(
        (linkedEntryOf(_received(_text('hello')), _account) as EntryWritten)
            .entry
            .toJson(),
      ),
    );
    expect(
      recording,
      isA<EntryRecorded>().having((r) => r.already, 'already', isFalse),
    );
  });

  test(
    'a redelivered part makes the same bytes, so it is recorded once',
    () async {
      final writer = _FakeWriter();
      await recordReceivedPart(
        _received(_text('hello')),
        _account,
        writer.write,
      );
      await recordReceivedPart(
        _received(_text('hello')),
        _account,
        writer.write,
      );

      expect(writer.sent, hasLength(2));
      expect(writer.sent.last.$1, writer.sent.first.$1);
      expect(writer.sent.last.$2, writer.sent.first.$2);
    },
  );

  test('two parts of one message carrying the same content make the same '
      'bytes, so they are one entry', () async {
    final writer = _FakeWriter();
    await recordReceivedPart(_received(_text('hello')), _account, writer.write);
    await recordReceivedPart(
      _received(_text('hello'), part: 1),
      _account,
      writer.write,
    );

    expect(writer.sent.last.$2, writer.sent.first.$2);
  });

  test('already recorded is taken, and says so', () async {
    final recording = await recordReceivedPart(
      _received(_text('hello')),
      _account,
      _FakeWriter(AlreadyRecorded.new).write,
    );

    expect(
      recording,
      isA<EntryRecorded>().having((r) => r.already, 'already', isTrue),
    );
  });

  test('the account\'s own message is recorded too', () async {
    final writer = _FakeWriter();
    final recording = await recordReceivedPart(
      _received(_text('sent from the phone'), fromThisAccount: true),
      _account,
      writer.write,
    );

    expect(recording, isA<EntryRecorded>());
    expect(writer.sent, hasLength(1));
  });

  group('an answer other than taken throws, so the part comes again:', () {
    for (final (name, answer) in <(String, WriteResult Function(ObjectId))>[
      ('refused', (_) => const WriteRefused('kind whatsapp-linked-event')),
      ('failed', (_) => const WriteFailed('disk full')),
      ('unanswered', (_) => const Unanswered('socket: no such file')),
      ('not the tip', NotTip.new),
    ]) {
      test(name, () {
        expect(
          recordReceivedPart(
            _received(_text('hello')),
            _account,
            _FakeWriter(answer).write,
          ),
          throwsA(isA<EntryNotTaken>()),
        );
      });
    }
  });

  test('a part a person never sees writes nothing', () async {
    final writer = _FakeWriter();
    final recording = await recordReceivedPart(
      _received(e2e.Message()..protocolMessage = e2e.ProtocolMessage()),
      _account,
      writer.write,
    );

    expect(writer.sent, isEmpty);
    expect(
      recording,
      isA<NothingRecorded>().having(
        (r) => r.writing,
        'writing',
        isA<NoEntry>(),
      ),
    );
  });

  test('a part that can\'t be written yet writes nothing', () async {
    final writer = _FakeWriter();
    final recording = await recordReceivedPart(
      _received(_text('hello'), noSentAt: true),
      _account,
      writer.write,
    );

    expect(writer.sent, isEmpty);
    expect(
      recording,
      isA<NothingRecorded>().having(
        (r) => r.writing,
        'writing',
        isA<EntryNotWritten>(),
      ),
    );
  });
}
