// Logs this machine's linked device in, sends one text message to a person
// or a group, prints what the server said, and logs out. A person is named
// by phone number, whose LID is looked up first.
//
//   dart run tool/send_text.dart <phone number, digits only> <text>
//   dart run tool/send_text.dart <group id>@g.us <text>
//
// Sessions it starts are kept in sessions/ beside the credentials, where
// log_in --receive keeps them, and this device's sender key for a group in
// own_sender_keys/. Messages that arrive meanwhile are left on
// the server, unreceipted: handing one over fails on purpose, so nothing
// about it is kept.
//
// Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
import 'dart:async';
import 'dart:io';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/client/message_ids.dart';
import 'package:whatsapp_client/src/client/client.dart';
import 'package:whatsapp_client/src/client/user_sync_stanzas.dart';

import 'group_argument.dart';
import 'this_machines_device_folder.dart';

Future<void> main(List<String> arguments) async {
  final (to, text) = switch (arguments) {
    [final number, final text] when RegExp(r'^\d{6,15}$').hasMatch(number) => (
      UserAtServerJid(number, JidServer.user),
      text,
    ),
    [final group, final text] => (groupNamed(group), text),
    _ => (null, ''),
  };
  if (to == null || text.isEmpty) {
    stderr.writeln(
      'usage: send_text <phone number, digits only | group id@g.us> <text>',
    );
    exit(64);
  }
  final device = await openThisMachinesDeviceFolder(Platform.environment);
  final file = device.credentials;
  final saved = await file.load();
  if (saved?.account == null) {
    stdout.writeln('No linked device in ${file.file.path}.');
    exit(1);
  }
  final client = await Client.start(
    credentials: saved!,
    save: (credentials) => saveOwnerOnly(file, credentials),
    receiver: (
      sessions: device.sessions,
      senderKeys: device.senderKeys,
      ownSenderKeys: device.ownSenderKeys,
      deliver: (message) async => throw _LeftOnServer(message.id),
    ),
  );
  final giveUp = Timer(const Duration(minutes: 2), client.close);
  exitCode = 1;
  await for (final event in client.events) {
    switch (event) {
      case LoggedIn():
        stdout.writeln('logged in as ${client.account.phoneNumberJid}');
        unawaited(_send(client, to, text));
      case LoginRefused(:final answer):
        stdout.writeln('login refused ($answer)');
      case IdentityChanged(:final device):
        stdout.writeln('identity key changed, now trusted: $device');
      case ClientTrouble(:final doing, :final error):
        stdout.writeln('trouble $doing: $error');
      case ReceiptArrived(:final receipt):
        stdout.writeln(
          'receipt ${receipt.kind.name} from ${receipt.device} for '
          '${receipt.messageIds.join(', ')}',
        );
      case MessageResent(:final id, :final device):
        stdout.writeln('sent $id again to $device');
      case DeliverFailed(error: _LeftOnServer()):
        break;
      case DeliverFailed(:final id, :final error):
        stdout.writeln('handing over $id failed: $error');
      case ClientFailed(:final error, :final stack):
        stdout.writeln('reading stopped: $error\n$stack');
      case ClientEnded(:final end):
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

Future<void> _send(Client client, UserAtServerJid to, String text) async {
  try {
    final SentMessage sent;
    if (to.server == JidServer.group) {
      sent = await client.sendGroupText(to, text);
    } else {
      final info = await client.lookUpUsers(UserSyncLookup.userInfo, [to]);
      final lid = info.where((user) => user.user == to).firstOrNull?.lid;
      if (lid == null) {
        stdout.writeln('the server names no LID for $to');
        return;
      }
      stdout.writeln('$to is $lid');
      sent = await client.sendText(lid, text);
    }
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
    await client.close();
  }
}
