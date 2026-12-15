// The phone's stored copy of a message, read as whatsmeow c9d56b9's
// ParseWebMessage reads it, for each kind of chat and for copies that
// can't be read.
import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:whatsapp_client/src/client/message_ids.dart';
import 'package:whatsapp_client/src/client/phone_resend_answers.dart';
import 'package:whatsapp_client/src/client/received_message.dart';
import 'package:whatsapp_client/src/pairing/account.dart';
import 'package:whatsapp_client/src/proto/waAdv/WAAdv.pb.dart';
import 'package:whatsapp_client/src/proto/waCommon/WACommon.pb.dart';
import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:whatsapp_client/src/proto/waWeb/WAWebProtobufsWeb.pb.dart';
import 'package:whatsapp_client/whatsapp_client.dart';

final _account = Account(
  phoneNumberJid: DeviceJid('61400000000', JidDomain.whatsapp, 4),
  lid: DeviceJid('100000000000004', JidDomain.lid, 4),
  signedDeviceIdentity: ADVSignedDeviceIdentity()
    ..details = [1]
    ..accountSignatureKey = List.filled(32, 1)
    ..accountSignature = List.filled(64, 2)
    ..deviceSignature = List.filled(64, 3),
  platform: 'android',
);

final _request = MessageId.parse('3EB0AA')!;

e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult _result(
  List<int> bytes,
) => e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult(
  placeholderMessageResendResponse:
      e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult_PlaceholderMessageResendResponse(
        webMessageInfoBytes: bytes,
      ),
);

ReceivedMessage _read(WebMessageInfo stored) => messageFromPhone(
  _result(stored.writeToBuffer()),
  request: _request,
  account: _account,
);

WebMessageInfo _stored(
  String chat, {
  bool fromMe = false,
  String? keyParticipant,
  String? participant,
  String? author,
}) => WebMessageInfo(
  key: MessageKey(
    remoteJID: chat,
    fromMe: fromMe,
    iD: 'm1',
    participant: keyParticipant,
  ),
  participant: participant,
  originalSelfAuthorUserJIDString: author,
  message: e2e.Message(conversation: 'hi'),
  messageTimestamp: Int64(1795442775),
);

void main() {
  test('a direct message comes from the other person', () {
    final message = _read(_stored('204061100000001@lid'));
    const them = UserAtServerJid('204061100000001', JidServer.lid);
    expect(message.id.value, 'm1');
    expect(message.chat, them);
    expect(message.sender, them);
    expect(message.fromThisAccount, isFalse);
    expect(message.sentAt, DateTime.utc(2026, 11, 23, 14, 6, 15));
    expect(message.phoneRequest, _request);
    expect(message.part, isNull);
    expect(
      message.content,
      isA<E2EContent>().having((c) => c.message.conversation, 'text', 'hi'),
    );
  });

  test('a group message comes from the participant, the message naming one '
      'before its key', () {
    const group = '120363000000000000@g.us';
    expect(
      _read(_stored(group, keyParticipant: '2@lid')).sender,
      const UserAtServerJid('2', JidServer.lid),
    );
    expect(
      _read(_stored(group, keyParticipant: '2@lid', participant: '3:7@lid'))
          .sender,
      DeviceJid('3', JidDomain.lid, 7),
    );
  });

  test("this account's own message is from its LID in a LID chat, its phone "
      'number elsewhere, or the author it names', () {
    final inLid = _read(_stored('2@lid', fromMe: true));
    expect(inLid.fromThisAccount, isTrue);
    expect(
      inLid.sender,
      const UserAtServerJid('100000000000004', JidServer.lid),
    );
    const byNumber = UserAtServerJid('61400000000', JidServer.user);
    expect(_read(_stored('1@g.us', fromMe: true)).sender, byNumber);
    expect(
      _read(_stored('1@g.us', fromMe: true, author: '100000000000004@lid'))
          .sender,
      const UserAtServerJid('100000000000004', JidServer.lid),
    );
  });

  test('a copy with no time has none', () {
    expect(_read(_stored('2@lid')..clearMessageTimestamp()).sentAt, isNull);
  });

  test('a copy that cannot be read is refused', () {
    for (final stored in [
      _stored('2@lid')..clearMessage(),
      _stored('2@lid')..key.clearID(),
      _stored('not a jid'),
      _stored('1@g.us'),
      _stored('1@g.us', participant: 'nobody'),
    ]) {
      expect(() => _read(stored), throwsFormatException);
    }
    expect(
      () => messageFromPhone(
        _result([0xff, 0xff]),
        request: _request,
        account: _account,
      ),
      throwsFormatException,
    );
    expect(
      () => messageFromPhone(
        e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult(),
        request: _request,
        account: _account,
      ),
      throwsFormatException,
    );
  });

  test('a JID is read from text, with its device when it has one', () {
    expect(
      Jid.parse('61400000001@s.whatsapp.net'),
      const UserAtServerJid('61400000001', JidServer.user),
    );
    expect(Jid.parse('2:12@lid'), DeviceJid('2', JidDomain.lid, 12));
    expect(
      Jid.parse('6140-1500@g.us'),
      const UserAtServerJid('6140-1500', JidServer.group),
    );
    for (final text in [
      '',
      'lid',
      '@lid',
      '2@',
      '2:@lid',
      '2:256@lid',
      '2:1@g.us',
      '2:x@lid',
      '2@lid@lid',
    ]) {
      expect(Jid.parse(text), isNull, reason: text);
    }
  });
}
