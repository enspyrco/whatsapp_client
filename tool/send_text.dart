// Logs this machine's linked device in, looks up the LID behind a phone
// number, sends it one text message, prints what the server said, and
// logs out.
//
//   dart run tool/send_text.dart <phone number, digits only> <text>
//
// Sessions it starts are kept in sessions/ beside the credentials, where
// log_in --receive keeps them. Messages that arrive meanwhile are left on
// the server, unreceipted: handing one over fails on purpose, so nothing
// about it is kept.
//
// Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
import 'dart:async';
import 'dart:io';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/message_ids.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';
import 'package:is_whatsapp_linked_device/src/session/user_sync_stanzas.dart';

import 'this_machines_device_folder.dart';

Future<void> main(List<String> arguments) async {
  final (phone, text) = switch (arguments) {
    [final number, final text] when RegExp(r'^\d{6,15}$').hasMatch(number) => (
      UserAtServerJid(number, JidServer.user),
      text,
    ),
    _ => (null, ''),
  };
  if (phone == null || text.isEmpty) {
    stderr.writeln('usage: send_text <phone number, digits only> <text>');
    exit(64);
  }
  final device = await openThisMachinesDeviceFolder(Platform.environment);
  final file = device.credentials;
  final saved = await file.load();
  if (saved?.account == null) {
    stdout.writeln('No linked device in ${file.file.path}.');
    exit(1);
  }
  final session = await LinkedSession.start(
    credentials: saved!,
    save: (credentials) => saveOwnerOnly(file, credentials),
    receiver: (
      sessions: device.sessions,
      senderKeys: device.senderKeys,
      deliver: (message) async => throw _LeftOnServer(message.id),
    ),
  );
  final giveUp = Timer(const Duration(minutes: 2), session.close);
  exitCode = 1;
  await for (final event in session.events) {
    switch (event) {
      case LoggedIn():
        stdout.writeln('logged in as ${session.account.phoneNumberJid}');
        unawaited(_send(session, phone, text));
      case LoginRefused(:final answer):
        stdout.writeln('login refused ($answer)');
      case IdentityChanged(:final device):
        stdout.writeln('identity key changed, now trusted: $device');
      case SessionTrouble(:final doing, :final error):
        stdout.writeln('trouble $doing: $error');
      case ReceiptArrived(:final receipt):
        stdout.writeln(
          'receipt ${receipt.kind.name} from ${receipt.device} for '
          '${receipt.messageIds.join(', ')}',
        );
      case DeliverFailed(error: _LeftOnServer()):
        break;
      case DeliverFailed(:final id, :final error):
        stdout.writeln('handing over $id failed: $error');
      case SessionFailed(:final error, :final stack):
        stdout.writeln('reading stopped: $error\n$stack');
      case SessionEnded(:final end):
        stdout.writeln('ended: $end');
      case PreKeysCounted() ||
          PreKeysUploaded() ||
          MarkedActive() ||
          NodeUnhandled() ||
          MessageReceipted() ||
          SenderKeyKept() ||
          OneTimePreKeyUsed() ||
          GivenPreKeysRetired() ||
          MessageNotRead() ||
          RetryReceiptSent() ||
          MessageAbandoned() ||
          MessageUnavailable() ||
          PhoneAskedToResend() ||
          OfflineQueueSent() ||
          MessageRefused():
        break;
    }
  }
  giveUp.cancel();
  exit(exitCode);
}

/// Refuses a message handed over, so the session keeps nothing of it and
/// sends no receipt.
final class _LeftOnServer implements Exception {
  const _LeftOnServer(this.id);

  final MessageId id;

  @override
  String toString() => 'left $id on the server';
}

Future<void> _send(
  LinkedSession session,
  UserAtServerJid phone,
  String text,
) async {
  try {
    final info = await session.lookUpUsers(UserSyncLookup.userInfo, [phone]);
    final lid = info.where((user) => user.user == phone).firstOrNull?.lid;
    if (lid == null) {
      stdout.writeln('the server names no LID for $phone');
      return;
    }
    stdout.writeln('$phone is $lid');
    final sent = await session.sendText(lid, text);
    stdout.writeln('sent ${sent.id}, taken at ${sent.at}');
    stdout.writeln('  reached: ${sent.reached.join(', ')}');
    for (final (:device, :why) in sent.missed) {
      stdout.writeln('  missed $device: $why');
    }
    if (!sent.deviceListCurrent) {
      stdout.writeln('  the server knows devices the lookup did not list');
    }
    exitCode = 0;
  } on Object catch (error) {
    stdout.writeln('send failed: $error');
  } finally {
    await session.close();
  }
}
