// Logs this machine's linked device in with its saved credentials, tops up
// its pre-keys on WhatsApp's server, marks it active, and stays connected
// for a while, printing what happens. Node contents are never printed:
// only each unhandled node's tag, type and sender.
//
//   dart run tool/log_in.dart [minutes] [--save-messages | --receive]
//
// When the connection drops it connects again, until the minutes are up.
// minutes defaults to 2; Ctrl-C or systemd's stop signal (SIGTERM) ends it
// early, closing the connection first. --save-messages writes each
// <message> stanza, encoded, into captured/ beside the credentials, one
// file per message named by its first ciphertext's hash, so a decrypter
// can be run on them offline. They are not acknowledged, so the server
// delivers them again at the next login.
//
// --receive decrypts each message, prints what kind it is (never what it
// says), keeps the Signal sessions in sessions/ beside the credentials, and
// sends the receipts that let the server delete it, which cannot be undone.
// Without it, messages are left on the server.
//
// Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
//
// It exits 3 when another connection replaced this one, 4 when the phone
// unlinked the device, 5 when WhatsApp refused this client's version as
// too old, and 1 for any other failure, so whatever runs it
// can tell a replacement from a crash without reading the output.
import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/connection/connection.dart';
import 'package:whatsapp_client/src/client/incoming_message.dart';
import 'package:whatsapp_client/src/pairing/pairing_stanzas.dart';
import 'package:whatsapp_client/src/registration/registration.dart';
import 'package:whatsapp_client/src/client/client.dart';
import 'package:whatsapp_client/src/client/received_message.dart';

import 'describe_message.dart';
import 'this_machines_device_folder.dart';

/// The exit code when another connection logged in with these keys.
const replacedExitCode = 3;

/// The exit code when the phone unlinked this device.
const deviceRemovedExitCode = 4;

/// The exit code when WhatsApp refused this client's version as too old.
const clientOutdatedExitCode = 5;

String _attribute(Node node, String name) => switch (node.attributes[name]) {
  TextValue(:final text) => text,
  JidValue(:final jid) => '$jid',
  null => '-',
};

Future<void> main(List<String> arguments) async {
  const saveFlag = '--save-messages';
  const receiveFlag = '--receive';
  final saveMessages = arguments.contains(saveFlag);
  final receive = arguments.contains(receiveFlag);
  final rest = [
    for (final argument in arguments)
      // wire-ok: the command line, read where it arrives
      if (argument != saveFlag && argument != receiveFlag) argument,
  ];
  final minutes = switch (rest) {
    [] => 2,
    [final text] => int.tryParse(text),
    _ => null,
  };
  if (minutes == null || minutes < 1 || (saveMessages && receive)) {
    stderr.writeln('usage: log_in [minutes] [--save-messages | --receive]');
    exit(64);
  }
  final device = await openThisMachinesDeviceFolder(Platform.environment);
  final file = device.credentials;
  final captured = Directory('${device.folder.path}/captured');
  if (saveMessages) await _ownerOnlyFolder(captured);
  final saved = await file.load();
  final account = saved?.account;
  if (saved == null || account == null) {
    stdout.writeln(
      'No linked device in ${file.file.path}. Run tool/link_device.dart first.',
    );
    exit(1);
  }

  stdout.writeln(
    'Logging in as ${account.phoneNumberJid} '
    '(${saved.oneTimePreKeys.uploadedCount} pre-keys uploaded before).',
  );
  final client = await Client.start(
    credentials: saved,
    save: (credentials) => saveOwnerOnly(file, credentials),
    receiver: receive
        ? (
            sessions: device.sessions,
            senderKeys: device.senderKeys,
            ownSenderKeys: device.ownSenderKeys,
            deliver: _print,
          )
        : null,
    askPhoneToResend: true,
    reconnect: true,
  );
  final stop = Timer(Duration(minutes: minutes), client.close);
  final stopSignals = [
    for (final signal in [ProcessSignal.sigint, ProcessSignal.sigterm])
      signal.watch().listen((_) {
        stdout.writeln('Closing.');
        unawaited(client.close());
      }),
  ];

  final unhandled = <String, int>{};
  await for (final event in client.events) {
    final now = DateTime.now().toIso8601String().substring(11, 19);
    switch (event) {
      case LoggedIn():
        stdout.writeln('$now logged in');
      case LoginRefused(:final answer):
        stdout.writeln('$now login refused ($answer)');
        if (answer.deviceRemoved) {
          stdout.writeln(
            'The phone removed this device. Delete ${file.file.path} '
            'and link again.',
          );
          exitCode = deviceRemovedExitCode;
        } else if (answer.reason == LoginRefusalReason.clientOutdated) {
          stdout.writeln(
            'WhatsApp no longer accepts version '
            '${whatsAppWebVersion.join('.')}. Set whatsAppWebVersion in '
            'lib/src/registration/registration.dart to the version in '
            "whatsmeow's store/clientpayload.go, then build again.",
          );
          exitCode = clientOutdatedExitCode;
        } else {
          exitCode = 1;
        }
      case PreKeysCounted(:final onServer, :final heldHere):
        stdout.writeln(
          '$now pre-keys: $onServer on the server, $heldHere uploaded from here',
        );
      case PreKeysUploaded(:final ids):
        stdout.writeln(
          '$now uploaded ${ids.length} pre-keys, ids ${ids.join(' ')}',
        );
      case MarkedActive():
        stdout.writeln('$now marked active');
      case NodeUnhandled(:final node):
        final kind = '${node.tag}/${_attribute(node, 'type')}';
        unhandled[kind] = (unhandled[kind] ?? 0) + 1;
        stdout.writeln(
          '$now not handled yet: <$kind> from ${_attribute(node, 'from')}',
        );
        if (IncomingMessage.parse(node) case final message? when saveMessages) {
          final kinds = [for (final part in message.parts) part.kind.wire];
          final path = await _save(captured, message);
          stdout.writeln(
            '$now   saved ${message.parts.length} encrypted parts $kinds '
            '(${message.unknownParts} unknown) to $path',
          );
        }
      case MessageReceipted(
        :final id,
        :final kinds,
        :final parts,
        :final again,
        :final neverReadable,
      ):
        final wires = [for (final kind in kinds) kind.wire];
        final unreadable = neverReadable == 0
            ? ''
            : ', $neverReadable sent before this device had the sender key';
        stdout.writeln(
          '$now receipted $id ${wires.join(',')}: $parts parts handed over, '
          '$again already had been$unreadable',
        );
      case SenderKeyKept(:final id, :final group, :final keyId):
        stdout.writeln('$now sender key $keyId kept from $id: $group');
      case OneTimePreKeyUsed(:final id, :final preKey):
        stdout.writeln('$now one-time pre-key ${preKey.value} used by $id');
      case GivenPreKeysRetired(:final preKeys):
        stdout.writeln(
          '$now retired directly given pre-keys ${preKeys.join(',')}',
        );
      case IdentityChanged(:final device):
        stdout.writeln('$now identity key changed, now trusted: $device');
      case MessageNotRead(:final id, :final reason, :final detail):
        stdout.writeln('$now left on the server: $id, ${reason.name} $detail');
        exitCode = 1;
      case RetryReceiptSent(:final id, :final tries, :final error):
        stdout.writeln('$now asked again for $id (try $tries): $error');
      case MessageAbandoned(:final id, :final retries, :final error):
        stdout.writeln('$now gave up on $id after $retries retries: $error');
        exitCode = 1;
      case MessageUnavailable(:final id, :final kind):
        stdout.writeln('$now no copy sent to this device: $id, ${kind.name}');
      case PhoneAskedToResend(:final id, :final request):
        stdout.writeln('$now asked the phone for $id in $request');
      case OfflineQueueSent(:final count):
        stdout.writeln('$now offline queue sent: $count stanzas');
      case MessageRefused(:final id, :final detail):
        stdout.writeln('$now refused $id: $detail');
        exitCode = 1;
      case ClientTrouble(:final doing, :final error):
        stdout.writeln('$now trouble $doing: $error');
        exitCode = 1;
      case ReceiptArrived(:final receipt):
        stdout.writeln(
          '$now receipt ${receipt.kind.name} from ${receipt.device} for '
          '${receipt.messageIds.join(', ')}',
        );
      case MessageResent(
        :final id,
        :final device,
        :final tries,
        :final newSession,
      ):
        stdout.writeln(
          '$now sent $id again to $device (try $tries'
          '${newSession ? ', new session' : ''})',
        );
      case DeliverFailed(:final id, :final part, :final error):
        stdout.writeln('$now handing over $id part $part failed: $error');
        exitCode = 1;
      case ClientFailed(:final error, :final stack):
        stdout.writeln('$now reading stopped: $error\n$stack');
        exitCode = 1;
      case ConnectionLost(:final end):
        stdout.writeln('$now connection lost, connecting again: $end');
      case ReconnectFailed(:final error):
        stdout.writeln(
          '$now could not connect again yet: '
          '${withoutPort(error)}',
        );
      case ClientEnded(:final end):
        stdout.writeln('$now ended: $end');
        switch (end) {
          case StreamReplacedEnd():
            exitCode = replacedExitCode;
          case DeviceRemovedEnd():
            exitCode = deviceRemovedExitCode;
          case StreamErrorEnd():
            exitCode = 1;
          case SocketClosedEnd() ||
              SocketFailedEnd() ||
              PingsUnansweredEnd() ||
              UnreadableFrameEnd() ||
              SendFailedEnd():
            break;
        }
    }
  }
  stop.cancel();
  for (final watching in stopSignals) {
    await watching.cancel();
  }
  if (unhandled.isNotEmpty) {
    stdout.writeln('Not handled yet, by kind: $unhandled');
  }
  exit(exitCode);
}

/// Prints what a received message is, never what it says.
Future<void> _print(ReceivedMessage message) async {
  final now = DateTime.now().toIso8601String().substring(11, 19);
  final what = switch (message.content) {
    E2EContent(message: final content) => describeMessage(content),
    ArmadilloContent(:final payload) => '${payload.length} bytes of Armadillo',
  };
  final ours = message.fromThisAccount ? ' (this account)' : '';
  final how = switch (message.phoneRequest) {
    final request? => "from the phone's answer to $request",
    null => 'part ${message.part}',
  };
  stdout.writeln(
    '$now received ${message.id} $how, '
    'sent by ${message.sender}$ours: $what',
  );
}

/// Creates [folder] if needed and makes it owner-only either way.
Future<void> _ownerOnlyFolder(Directory folder) async {
  await folder.create(recursive: true);
  final chmod = await Process.run('chmod', ['700', folder.path]);
  if (chmod.exitCode != 0) {
    stderr.writeln('could not make ${folder.path} owner-only: ${chmod.stderr}');
    exit(1);
  }
}

/// Writes [message]'s node, encoded, owner-only. A redelivery of the same
/// message carries the same ciphertext, so it lands on the same name.
Future<String> _save(Directory folder, IncomingMessage message) async {
  final bytes = encodeBinaryNode(message.node);
  final named = message.parts.isEmpty ? bytes : message.parts.first.ciphertext;
  final name = sha256.convert(named).toString().substring(0, 16);
  final file = File('${folder.path}/$name.bin');
  await file.writeAsBytes(const []);
  final chmod = await Process.run('chmod', ['600', file.path]);
  if (chmod.exitCode != 0) {
    await file.delete();
    throw FileSystemException('could not make it owner-only', file.path);
  }
  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}
