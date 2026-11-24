import 'package:is_whatsapp_linked_device/src/binary/jid.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';
import 'package:test/test.dart';

void main() {
  test('names follow whatsmeow SignalAddress: a domain suffix off the '
      'WhatsApp server', () {
    String? name(Jid jid) => SignalAddress.of(jid)?.toString();
    expect(
      name(const UserAtServerJid('61400000000', JidServer.user)),
      '61400000000.0',
    );
    expect(
      name(DeviceJid('61400000000', JidDomain.whatsapp, 3)),
      '61400000000.3',
    );
    expect(
      name(DeviceJid('100000000000004', JidDomain.lid, 0)),
      '100000000000004_1.0',
    );
    expect(
      name(const UserAtServerJid('100000000000004', JidServer.lid)),
      '100000000000004_1.0',
    );
    expect(name(DeviceJid('5', JidDomain.hostedLid, 99)), '5_129.99');
    expect(name(DeviceJid.withAgent('61400000000', 7, 2)), '61400000000.2');
  });

  test('a phone number and a LID with the same digits are different', () {
    expect(
      SignalAddress.of(DeviceJid('123', JidDomain.whatsapp, 0)),
      isNot(SignalAddress.of(DeviceJid('123', JidDomain.lid, 0))),
    );
  });

  test('no address for Messenger, interop, or a user that is not plain', () {
    expect(SignalAddress.of(MessengerDeviceJid('1', 0)), isNull);
    expect(SignalAddress.of(InteropDeviceJid('1', 0, 1)), isNull);
    expect(SignalAddress.of(DeviceJid('../x', JidDomain.whatsapp, 0)), isNull);
    expect(SignalAddress.of(const UserAtServerJid('', JidServer.user)), isNull);
  });
}
