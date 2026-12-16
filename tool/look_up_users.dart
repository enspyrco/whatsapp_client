// Logs this machine's linked device in, asks the server about this
// account's own user (its devices, and the LID behind its phone number),
// fetches this device's own pre-key bundle, prints the answers, and logs
// out. It reads nothing else: messages are left on the server,
// unreceipted. The bundle fetch uses up one of this device's own one-time
// pre-keys on the server.
//
//   dart run tool/look_up_users.dart [<group id>@g.us]
//
// With a group, it also asks who is in it, and prints how it addresses its
// members, how many there are, and how many devices they have.
//
// The LID the server names is checked against the one saved at linking,
// this device must be among the devices listed, and the bundle must carry
// this device's own keys; any mismatch exits with 1. Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
import 'dart:async';
import 'dart:io';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/pairing/account.dart';
import 'package:whatsapp_client/src/client/client.dart';
import 'package:whatsapp_client/src/client/pre_key_bundle_stanzas.dart';
import 'package:whatsapp_client/src/client/user_sync_stanzas.dart';

import 'group_argument.dart';
import 'this_machines_device_folder.dart';

Future<void> main(List<String> arguments) async {
  final group = switch (arguments) {
    [final named] => groupNamed(named),
    _ => null,
  };
  if (arguments.isNotEmpty && group == null) {
    stderr.writeln('usage: look_up_users [<group id>@g.us]');
    exit(64);
  }
  final device = await openThisMachinesDeviceFolder(Platform.environment);
  final file = device.credentials;
  final saved = await file.load();
  final account = saved?.account;
  if (saved == null || account == null) {
    stdout.writeln('No linked device in ${file.file.path}.');
    exit(1);
  }
  final phone = UserAtServerJid(account.phoneNumberJid.user, JidServer.user);
  final lid = UserAtServerJid(account.lid.user, JidServer.lid);

  final client = await Client.start(
    credentials: saved,
    save: (credentials) => saveOwnerOnly(file, credentials),
  );
  final giveUp = Timer(const Duration(minutes: 2), client.close);
  await for (final event in client.events) {
    switch (event) {
      case LoggedIn():
        stdout.writeln('logged in as ${account.phoneNumberJid}');
        unawaited(_lookUp(client, account, phone, lid, group));
      case LoginRefused(:final answer):
        stdout.writeln('login refused ($answer)');
        exitCode = 1;
      case ClientTrouble(:final doing, :final error):
        stdout.writeln('trouble $doing: $error');
      case ReceiptArrived():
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
          IdentityChanged() ||
          MessageNotRead() ||
          RetryReceiptSent() ||
          MessageAbandoned() ||
          MessageUnavailable() ||
          PhoneAskedToResend() ||
          OfflineQueueSent() ||
          ConnectionLost() ||
          ReconnectFailed() ||
          MessageResent() ||
          MessageRefused():
        break;
    }
  }
  giveUp.cancel();
  exit(exitCode);
}

Future<void> _lookUp(
  Client client,
  Account account,
  UserAtServerJid phone,
  UserAtServerJid lid,
  UserAtServerJid? group,
) async {
  try {
    final info = await client.lookUpUsers(UserSyncLookup.userInfo, [phone]);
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
        ...await client.lookUpUsers(UserSyncLookup.devices, [user]),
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
    if (group != null) await _lookUpGroup(client, group);
    await _fetchOwnBundle(client, account);
  } on Object catch (error) {
    stdout.writeln('lookup failed: $error');
    exitCode = 1;
  } finally {
    await client.close();
  }
}

/// Counts [group]'s members and their devices, naming none of them.
Future<void> _lookUpGroup(Client client, UserAtServerJid group) async {
  final found = await client.lookUpGroupMembers(group);
  final users = await client.lookUpUsers(UserSyncLookup.devices, [
    for (final member in found.members) member.user,
  ]);
  final devices = [for (final user in users) ...user.devices];
  stdout.writeln(
    '$group: addressed by ${found.addressing.name}, '
    '${found.members.length} members, ${users.length} of them answered for, '
    '${devices.length} devices, phash ${participantListHash(devices)}',
  );
}

/// Fetches this device's own pre-key bundle, which uses up one of its own
/// one-time pre-keys on the server, and checks the server hands back the
/// keys this device uploaded.
Future<void> _fetchOwnBundle(Client client, Account account) async {
  final keys = client.credentials.keys;
  final [fetched] = await client.fetchPreKeyBundles([account.phoneNumberJid]);
  switch (fetched) {
    case PreKeyBundleRefused(:final problem, :final detail):
      stdout.writeln('own bundle refused: ${problem.name} $detail');
      exitCode = 1;
    case PreKeyBundleFetched(:final device, :final bundle):
      final oneTime = bundle.oneTimePreKey?.id.value;
      stdout.writeln(
        'own bundle for $device: registration ${bundle.registrationId}, '
        'signed pre-key ${bundle.signedPreKeyId}, one-time pre-key $oneTime',
      );
      final checks = {
        'identity key': _same(bundle.identityKey, keys.identity.publicKey),
        'registration id': bundle.registrationId == keys.registrationId,
        'signed pre-key id': bundle.signedPreKeyId == keys.signedPreKeyId,
      };
      for (final MapEntry(key: what, value: same) in checks.entries) {
        if (!same) {
          stdout.writeln('MISMATCH: the bundle\'s $what is not this device\'s');
          exitCode = 1;
        }
      }
  }
}

bool _same(List<int> a, List<int> b) =>
    a.length == b.length &&
    [for (var i = 0; i < a.length; i++) i].every((i) => a[i] == b[i]);
