// The key a resend request names, as whatsmeow c9d56b9's BuildMessageKey
// builds it, for each way a message reaches this device.
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/session/incoming_message.dart';
import 'package:is_whatsapp_linked_device/src/session/phone_resend_requests.dart';
import 'package:test/test.dart';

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

IncomingMessage _message(Map<String, Jid> jids) => IncomingMessage.parse(
  Node(
    'message',
    attributes: {
      'id': const TextValue('m1'),
      for (final MapEntry(:key, :value) in jids.entries) key: JidValue(value),
    },
  ),
)!;

void main() {
  test('a direct message from someone names their chat without a device, '
      'not from us, with no participant', () {
    final key = messageKeyOf(
      _message({'from': DeviceJid('204061100000001', JidDomain.lid, 7)}),
      _account,
    );
    expect(key.remoteJID, '204061100000001@lid');
    expect(key.fromMe, isFalse);
    expect(key.iD, 'm1');
    expect(key.hasParticipant(), isFalse);
  });

  test('a group message names the group, and its sender without a device '
      'as participant', () {
    final key = messageKeyOf(
      _message({
        'from': const UserAtServerJid('120363000000000000', JidServer.group),
        'participant': DeviceJid('204061100000001', JidDomain.lid, 7),
      }),
      _account,
    );
    expect(key.remoteJID, '120363000000000000@g.us');
    expect(key.fromMe, isFalse);
    expect(key.participant, '204061100000001@lid');
  });

  test("our own device's copy names the chat it went to, from us", () {
    final key = messageKeyOf(
      _message({
        'from': DeviceJid('100000000000004', JidDomain.lid, 0),
        'recipient': const UserAtServerJid('204061100000001', JidServer.lid),
      }),
      _account,
    );
    expect(key.remoteJID, '204061100000001@lid');
    expect(key.fromMe, isTrue);
    expect(key.hasParticipant(), isFalse);
  });

  test("our own message in a group names no participant", () {
    final key = messageKeyOf(
      _message({
        'from': const UserAtServerJid('120363000000000000', JidServer.group),
        'participant': DeviceJid('61400000000', JidDomain.whatsapp, 0),
      }),
      _account,
    );
    expect(key.fromMe, isTrue);
    expect(key.hasParticipant(), isFalse);
  });

  test("the phone is device 0 of the account's LID", () {
    expect(
      accountPhone(_account),
      DeviceJid('100000000000004', JidDomain.lid, 0),
    );
  });
}
