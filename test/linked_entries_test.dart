import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:is_whatsapp_linked_device/src/session/linked_entries.dart';
import 'package:is_whatsapp_linked_device/src/session/received_message.dart';
import 'package:is_whatsapp_linked_device/src/entries/linked_entry.dart';
import 'package:is_whatsapp_linked_device/src/session/message_ids.dart';
import 'package:test/test.dart';

const _ownLid = '100000000000004';
const _ownPhoneNumber = '61400000000';
const _friendLid = '204061100000001';
const _friendPhoneNumber = '61411111111';
const _group = UserAtServerJid('120363000000000000', JidServer.group);
final _sentAt = DateTime.utc(2026, 11, 23, 14, 6, 15);

LinkedAccount _account() => LinkedAccount(
  phoneNumberJid: DeviceJid(_ownPhoneNumber, JidDomain.whatsapp, 4),
  lid: DeviceJid(_ownLid, JidDomain.lid, 4),
  signedDeviceIdentity: ADVSignedDeviceIdentity()
    ..details = [1]
    ..accountSignatureKey = List.filled(32, 1)
    ..accountSignature = List.filled(64, 2)
    ..deviceSignature = List.filled(64, 3),
  platform: 'android',
);

ReceivedMessage _received(
  e2e.Message message, {
  Jid chat = _group,
  Jid? sender,
  Jid? senderInOtherForm,
  Jid? chatInOtherForm,
  bool fromThisAccount = false,
  DateTime? sentAt,
  bool noSentAt = false,
}) => ReceivedMessage(
  id: MessageId.parse('3EB0ABC')!,
  chat: chat,
  sender: sender ?? DeviceJid(_friendLid, JidDomain.lid, 2),
  fromThisAccount: fromThisAccount,
  part: 0,
  content: E2EContent(message),
  sentAt: noSentAt ? null : (sentAt ?? _sentAt),
  chatInOtherForm: chatInOtherForm,
  senderInOtherForm: senderInOtherForm,
);

e2e.Message _reply(
  String text, {
  String? quotedId = 'QUOTED1',
  String? participant,
  List<String> mentioned = const [],
  String? quotedText,
}) {
  final context = e2e.ContextInfo()..mentionedJID.addAll(mentioned);
  if (quotedId != null) context.stanzaID = quotedId;
  if (participant != null) context.participant = participant;
  if (quotedText != null) {
    context.quotedMessage = e2e.Message()..conversation = quotedText;
  }
  return e2e.Message()
    ..extendedTextMessage = (e2e.ExtendedTextMessage()
      ..text = text
      ..contextInfo = context);
}

LinkedMessage _written(LinkedEntryWriting writing) => switch (writing) {
  EntryWritten(:final entry) => entry,
  NoEntry() || EntryNotWritten() => fail('not written: $writing'),
};

String _why(LinkedEntryWriting writing) => switch (writing) {
  EntryNotWritten(:final why) => why,
  EntryWritten() || NoEntry() => fail('expected no entry: $writing'),
};

void main() {
  group('a reply', () {
    test('to this account, by LID, is a reply from this account', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            _reply(
              'go on',
              participant: '$_ownLid@lid',
              quotedText: 'here is the plan',
            ),
            senderInOtherForm: const UserAtServerJid(
              _friendPhoneNumber,
              JidServer.user,
            ),
          ),
          _account(),
        ),
      );
      expect(entry.chat.value, _group.toString());
      expect(entry.id.value, '3EB0ABC');
      expect(entry.sentAt, _sentAt);
      expect(entry.content, isA<LinkedText>());
      expect((entry.content as LinkedText).text, 'go on');
      expect(entry.sender.lid?.value, '$_friendLid@lid');
      expect(
        entry.sender.phoneNumber?.value,
        '$_friendPhoneNumber@s.whatsapp.net',
      );
      final reply = entry.replyTo!;
      expect(reply.id.value, 'QUOTED1');
      expect(reply.author.lid?.value, '$_ownLid@lid');
      expect(reply.fromThisAccount, isTrue);
      expect(reply.preview, 'here is the plan');
      expect(entry.mentionsThisAccount, isFalse);
    });

    test('to this account by phone number, from a device, counts too', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            _reply('yes', participant: '$_ownPhoneNumber:4@s.whatsapp.net'),
          ),
          _account(),
        ),
      );
      expect(entry.replyTo!.fromThisAccount, isTrue);
      expect(
        entry.replyTo!.author.phoneNumber?.value,
        '$_ownPhoneNumber@s.whatsapp.net',
      );
    });

    test('to someone else is not from this account', () {
      final entry = _written(
        linkedEntryOf(
          _received(_reply('agreed', participant: '$_friendLid@lid')),
          _account(),
        ),
      );
      expect(entry.replyTo!.fromThisAccount, isFalse);
    });

    test('with no author is not written', () {
      expect(
        _why(linkedEntryOf(_received(_reply('who?')), _account())),
        contains('no author'),
      );
    });

    test('context with no quoted id is no reply', () {
      final entry = _written(
        linkedEntryOf(
          _received(_reply('hi', quotedId: null, mentioned: ['$_ownLid@lid'])),
          _account(),
        ),
      );
      expect(entry.replyTo, isNull);
      expect(entry.mentionsThisAccount, isTrue);
    });
  });

  group('a mention', () {
    test('of this account by either form, among others, is a mention', () {
      for (final jid in ['$_ownLid@lid', '$_ownPhoneNumber@s.whatsapp.net']) {
        final entry = _written(
          linkedEntryOf(
            _received(
              _reply(
                '@you',
                quotedId: null,
                mentioned: ['$_friendLid@lid', jid],
              ),
            ),
            _account(),
          ),
        );
        expect(entry.mentionsThisAccount, isTrue, reason: jid);
      }
    });

    test('of someone else only is not', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            _reply('@them', quotedId: null, mentioned: ['$_friendLid@lid']),
          ),
          _account(),
        ),
      );
      expect(entry.mentionsThisAccount, isFalse);
    });

    test('in a poll is read from the poll', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..pollCreationMessageV3 = (e2e.PollCreationMessage()
                ..name = 'Lunch?'
                ..options.addAll([
                  e2e.PollCreationMessage_Option()..optionName = 'Yes',
                  e2e.PollCreationMessage_Option()..optionName = 'No',
                ])
                ..selectableOptionsCount = 1
                ..contextInfo = (e2e.ContextInfo()
                  ..mentionedJID.add('$_ownLid@lid'))),
          ),
          _account(),
        ),
      );
      final poll = entry.content as LinkedPoll;
      expect(poll.question, 'Lunch?');
      expect(poll.options, ['Yes', 'No']);
      expect(poll.selectableCount, 1);
      expect(entry.mentionsThisAccount, isTrue);
    });
  });

  group('a direct message', () {
    test('plain text from a LID is that LID\'s chat, with no mention', () {
      final friend = DeviceJid(_friendLid, JidDomain.lid, 0);
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()..conversation = 'yo',
            chat: friend,
            sender: friend,
          ),
          _account(),
        ),
      );
      expect(entry.chat.value, '$_friendLid@lid');
      expect(entry.chat.isGroup, isFalse);
      expect(entry.mentionsThisAccount, isFalse);
      expect(entry.replyTo, isNull);
    });

    test('from a phone number is the chat of the LID the stanza gives', () {
      final friend = DeviceJid(_friendPhoneNumber, JidDomain.whatsapp, 0);
      final lid = DeviceJid(_friendLid, JidDomain.lid, 0);
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()..conversation = 'yo',
            chat: friend,
            sender: friend,
            chatInOtherForm: lid,
            senderInOtherForm: lid,
          ),
          _account(),
        ),
      );
      expect(entry.chat.value, '$_friendLid@lid');
      expect(
        entry.sender.phoneNumber?.value,
        '$_friendPhoneNumber@s.whatsapp.net',
      );
      expect(entry.sender.lid?.value, '$_friendLid@lid');
    });

    test('from a phone number with no LID is not written', () {
      final friend = DeviceJid(_friendPhoneNumber, JidDomain.whatsapp, 0);
      expect(
        _why(
          linkedEntryOf(
            _received(
              e2e.Message()..conversation = 'yo',
              chat: friend,
              sender: friend,
            ),
            _account(),
          ),
        ),
        contains('no LID or group'),
      );
    });
  });

  group('wrappers', () {
    test('a copy from this account\'s own device is read inside', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..deviceSentMessage = (e2e.DeviceSentMessage()
                ..destinationJID = '$_friendLid@lid'
                ..message = (e2e.Message()..conversation = 'from my phone')),
            fromThisAccount: true,
            sender: DeviceJid(_ownLid, JidDomain.lid, 0),
          ),
          _account(),
        ),
      );
      expect((entry.content as LinkedText).text, 'from my phone');
      expect(entry.fromThisAccount, isTrue);
    });

    test('a disappearing message is read inside', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..ephemeralMessage = (e2e.FutureProofMessage()
                ..message = _reply('soon gone', participant: '$_ownLid@lid')),
          ),
          _account(),
        ),
      );
      expect((entry.content as LinkedText).text, 'soon gone');
      expect(entry.replyTo!.fromThisAccount, isTrue);
    });

    test('wrappers inside wrappers are all taken off', () {
      final entry = _written(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..ephemeralMessage = (e2e.FutureProofMessage()
                ..message = (e2e.Message()
                  ..viewOnceMessage = (e2e.FutureProofMessage()
                    ..message = (e2e.Message()
                      ..spoilerMessage = (e2e.FutureProofMessage()
                        ..message = (e2e.Message()
                          ..conversation = 'hidden')))))),
          ),
          _account(),
        ),
      );
      expect((entry.content as LinkedText).text, 'hidden');
    });

    for (final (name, wrap)
        in <(String, void Function(e2e.Message, e2e.FutureProofMessage))>[
          ('a bot invocation', (m, w) => m.botInvokeMessage = w),
          ('a spoiler', (m, w) => m.spoilerMessage = w),
          ('a message a bot forwarded', (m, w) => m.botForwardedMessage = w),
          ('a group mention', (m, w) => m.groupMentionedMessage = w),
        ]) {
      test('$name is read inside', () {
        final message = e2e.Message();
        wrap(
          message,
          e2e.FutureProofMessage()
            ..message = (e2e.Message()..conversation = 'inside'),
        );
        final entry = _written(linkedEntryOf(_received(message), _account()));
        expect((entry.content as LinkedText).text, 'inside');
      });
    }

    test('an edit is not read as a new message', () {
      expect(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..editedMessage = (e2e.FutureProofMessage()
                ..message = (e2e.Message()..conversation = 'changed')),
          ),
          _account(),
        ),
        isA<EntryNotWritten>(),
      );
    });
  });

  group('no entry', () {
    test('for a sender key alone', () {
      expect(
        linkedEntryOf(
          _received(
            e2e.Message()
              ..senderKeyDistributionMessage =
                  (e2e.SenderKeyDistributionMessage()
                    ..groupID = _group.toString()),
          ),
          _account(),
        ),
        isA<NoEntry>(),
      );
    });

    test('for a protocol message alone', () {
      expect(
        linkedEntryOf(
          _received(e2e.Message()..protocolMessage = e2e.ProtocolMessage()),
          _account(),
        ),
        isA<NoEntry>(),
      );
    });
  });

  group('not written', () {
    test('content not read yet names its kind', () {
      expect(
        _why(
          linkedEntryOf(
            _received(
              e2e.Message()
                ..reactionMessage = (e2e.ReactionMessage()..text = '👍'),
            ),
            _account(),
          ),
        ),
        contains('reactionMessage'),
      );
    });

    test('a stanza with no t', () {
      expect(
        _why(
          linkedEntryOf(
            _received(e2e.Message()..conversation = 'hi', noSentAt: true),
            _account(),
          ),
        ),
        contains('no t'),
      );
    });

    test('an Armadillo payload', () {
      final received = ReceivedMessage(
        id: MessageId.parse('3EB0ABC')!,
        chat: _group,
        sender: DeviceJid(_friendLid, JidDomain.lid, 2),
        fromThisAccount: false,
        part: 0,
        content: ArmadilloContent(Uint8List(0)),
        sentAt: _sentAt,
        chatInOtherForm: null,
        senderInOtherForm: null,
      );
      expect(_why(linkedEntryOf(received, _account())), contains('Armadillo'));
    });
  });

  test('a written entry round-trips through the reader', () {
    final entry = _written(
      linkedEntryOf(
        _received(
          _reply('go on', participant: '$_ownLid@lid', quotedText: 'plan'),
        ),
        _account(),
      ),
    );
    final read = LinkedEntry.fromJson(entry.toJson()) as LinkedMessage;
    expect(read.toJson(), entry.toJson());
    expect(read.replyTo!.fromThisAccount, isTrue);
  });
}
