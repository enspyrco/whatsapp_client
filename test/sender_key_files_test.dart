// Which chats hold sender keys, and the files they are kept in.
import 'dart:io';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_key_files.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';
import 'package:test/test.dart';

import 'support/sender_key_sender.dart';

void main() {
  final sender = SignalAddress.of(
    DeviceJid('100000000000009', JidDomain.lid, 9),
  )!;

  group('SenderKeyName.of', () {
    test('a group or broadcast list holds sender keys', () {
      for (final chat in [
        const UserAtServerJid('120363000000000000', JidServer.group),
        const UserAtServerJid('61412345678-1600000000', JidServer.group),
        const UserAtServerJid('status', JidServer.broadcast),
      ]) {
        expect(SenderKeyName.of(chat, sender), isNotNull, reason: '$chat');
      }
    });

    test('a person, a device, or another server does not', () {
      for (final chat in [
        const UserAtServerJid('61412345678', JidServer.user),
        const UserAtServerJid('120363000000000000', JidServer.newsletter),
        DeviceJid('61412345678', JidDomain.whatsapp, 0),
      ]) {
        expect(SenderKeyName.of(chat, sender), isNull, reason: '$chat');
      }
    });

    test('a group id that could leave the folder does not', () {
      for (final user in ['../x', 'a/b', 'a+b', '']) {
        expect(
          SenderKeyName.of(UserAtServerJid(user, JidServer.group), sender),
          isNull,
          reason: user,
        );
      }
    });

    test('the file name names the group and the sender', () {
      final name = SenderKeyName.of(
        const UserAtServerJid('61412345678-1600000000', JidServer.group),
        sender,
      )!;
      expect(name.fileName, '61412345678-1600000000@g.us+100000000000009_1.9');
    });
  });

  test('a saved record loads back, and a missing one is empty', () async {
    final dir = await Directory.systemTemp.createTemp('sender_keys');
    addTearDown(() => dir.delete(recursive: true));
    final files = SenderKeyFiles(Directory('${dir.path}/sender_keys'));
    final name = SenderKeyName.of(
      const UserAtServerJid('120363000000000000', JidServer.group),
      sender,
    )!;
    expect((await files.load(name)).states, isEmpty);

    final key = await SenderKeySender.start(keyId: 3);
    final record = SenderKeyRecord.empty.withDistribution(
      SenderKeyDistribution.parse(key.distribution())!,
    );
    await files.save(name, record);
    final loaded = await files.load(name);
    expect(loaded.toJson(), record.toJson());
    final message = SenderKeyMessage.parse(await key.encrypt([1, 2, 3]))!;
    expect((await loaded.decrypt(message)).plaintext, [1, 2, 3]);
  });
}
