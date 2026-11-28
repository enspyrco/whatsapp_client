// Logs this machine's linked device in, asks the server about this
// account's own user (its devices, and the LID behind its phone number),
// prints the answers, and logs out. It reads nothing else: messages are
// left on the server, unreceipted.
//
//   dart run tool/look_up_users.dart
//
// The LID the server names is checked against the one saved at linking,
// and this device must be among the devices listed; either mismatch exits
// with 1. Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
import 'dart:async';
import 'dart:io';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';
import 'package:is_whatsapp_linked_device/src/session/user_sync_stanzas.dart';

import 'device_credentials_file.dart';

Future<void> main() async {
  final file = deviceCredentialsFile(Platform.environment);
  final saved = await file.load();
  final account = saved?.account;
  if (saved == null || account == null) {
    stdout.writeln('No linked device in ${file.file.path}.');
    exit(1);
  }
  final phone = UserAtServerJid(account.phoneNumberJid.user, JidServer.user);
  final lid = UserAtServerJid(account.lid.user, JidServer.lid);

  final session = await LinkedSession.start(
    credentials: saved,
    save: (credentials) => saveOwnerOnly(file, credentials),
  );
  final giveUp = Timer(const Duration(minutes: 2), session.close);
  await for (final event in session.events) {
    switch (event) {
      case LoggedIn():
        stdout.writeln('logged in as ${account.phoneNumberJid}');
        unawaited(_lookUp(session, account, phone, lid));
      case LoginRefused(:final answer):
        stdout.writeln('login refused (reason ${answer.reason ?? 'none'})');
        exitCode = 1;
      case SessionTrouble(:final doing, :final error):
        stdout.writeln('trouble $doing: $error');
      case SessionEnded(:final end):
        stdout.writeln('ended: $end');
      case PreKeysCounted() ||
          PreKeysUploaded() ||
          MarkedActive() ||
          NodeUnhandled() ||
          MessageReceipted() ||
          SenderKeyKept() ||
          OneTimePreKeyUsed() ||
          MessageNotRead() ||
          MessageRefused():
        break;
    }
  }
  giveUp.cancel();
  exit(exitCode);
}

Future<void> _lookUp(
  LinkedSession session,
  LinkedAccount account,
  UserAtServerJid phone,
  UserAtServerJid lid,
) async {
  try {
    final info = await session.lookUpUsers(UserSyncLookup.userInfo, [phone]);
    for (final user in info) {
      stdout.writeln('user info: ${user.user} has LID ${user.lid}');
      stdout.writeln('  devices: ${user.devices.join(', ')}');
    }
    final named = info.where((u) => u.user == phone).firstOrNull?.lid;
    if (named != lid) {
      stdout.writeln(
        'MISMATCH: the server names LID $named, linking saved $lid',
      );
      exitCode = 1;
    }
    // One request each: asked about both at once, the server answers only
    // for the phone number.
    final devices = [
      for (final user in [phone, lid])
        ...await session.lookUpUsers(UserSyncLookup.devices, [user]),
    ];
    for (final user in devices) {
      stdout.writeln('devices of ${user.user}: ${user.devices.join(', ')}');
      stdout.writeln('  phash ${participantListHash(user.devices)}');
    }
    final listed = devices.expand((u) => u.devices).toSet();
    for (final self in [account.phoneNumberJid, account.lid]) {
      if (!listed.contains(self)) {
        stdout.writeln('MISSING: this device, $self, is not listed');
        exitCode = 1;
      }
    }
  } on Object catch (error) {
    stdout.writeln('lookup failed: $error');
    exitCode = 1;
  } finally {
    await session.close();
  }
}
