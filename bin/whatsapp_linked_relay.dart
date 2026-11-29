/// The linked device's relay: logs in with its saved credentials, stays
/// connected, and records each received message that makes a LinkedEntry
/// to the logbook as a `whatsapp-linked-event` entry. A message is
/// acknowledged to WhatsApp only once the logbook has it. The relay sends
/// nothing.
///
///   STATE_DIRECTORY=/var/lib/...   holds device.json (from link_device),
///                                  sessions/ and sender_keys/. systemd sets
///                                  it from the unit's StateDirectory.
///                                  Required, and an absolute path
///   LOGBOOK_SOCKET=/run/...sock    the logbook writer's Unix socket. The
///                                  writer's sender table must let this
///                                  user write `whatsapp-linked-event`.
///                                  Required, and an absolute path
///
/// It prints what happens and never what a message says. It runs until the
/// connection ends, and the service manager starts it again. Exit codes:
///   0   stopped by SIGTERM or SIGINT
///   1   the connection ended or reading failed: start it again
///   3   another client logged in with these credentials (440): starting
///       again would end that one, so don't
///   4   the phone removed this device: link it again
///   78  misconfigured
library;

import 'dart:async';
import 'dart:io';

import 'package:is_logbook_client/is_logbook_client.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/relay/linked_entry_recording.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_entries.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';
import 'package:is_whatsapp_linked_device/src/session/received_message.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_key_files.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session_files.dart';

const _exitReplaced = 3;
const _exitRemoved = 4;
const _exitMisconfigured = 78;

Future<void> main() async {
  final env = Platform.environment;
  final state = _absolute(env, 'STATE_DIRECTORY');
  final socket = _absolute(env, 'LOGBOOK_SOCKET');
  final file = CredentialsFile(File('$state/device.json'));
  final saved = await file.load();
  final account = saved?.account;
  if (saved == null || account == null) {
    stderr.writeln('abort: no linked device in ${file.file.path}');
    exit(_exitMisconfigured);
  }
  // Not checked for at start: the writer may start after the relay, and
  // until it answers, each message is left on the server and comes again.
  final writer = LogbookWriter(socket);

  _log('logging in as ${account.lid}, recording to $socket');
  final session = await LinkedSession.start(
    credentials: saved,
    save: file.save,
    receiver: (
      sessions: SignalSessionFiles(Directory('$state/sessions')),
      senderKeys: SenderKeyFiles(Directory('$state/sender_keys')),
      deliver: (message) => _record(message, account, writer),
    ),
  );
  var stopped = false;
  void stop(ProcessSignal _) {
    if (stopped) return;
    stopped = true;
    _log('stopping');
    unawaited(session.close());
  }

  final signals = [
    ProcessSignal.sigterm.watch().listen(stop),
    ProcessSignal.sigint.watch().listen(stop),
  ];

  var code = 0;
  await for (final event in session.events) {
    switch (event) {
      case LoggedIn():
        _log('logged in');
      case LoginRefused(:final answer):
        _log('login refused (reason ${answer.reason ?? 'none given'})');
        code = answer.deviceRemoved ? _exitRemoved : 1;
      case MessageReceipted(:final id, :final parts, :final again):
        _log('acknowledged $id: $parts parts recorded, $again had been');
      case DeliverFailed(:final id, :final part, :final error):
        _log('left on the server: $id part $part, $error');
      case MessageNotRead(:final id, :final reason, :final detail):
        _log('left on the server: $id, ${reason.name} $detail');
      case MessageRefused(:final id, :final detail):
        _log('refused $id: $detail');
      case SessionTrouble(:final doing, :final error):
        _log('trouble $doing: $error');
      case IdentityChanged(:final device):
        _log('identity key changed, now trusted: $device');
      case SessionFailed(:final error, :final stack):
        _log('reading stopped: $error\n$stack');
        code = 1;
      case SessionEnded(:final end):
        _log('ended: $end');
        if (!stopped && code == 0) {
          code = switch (end) {
            StreamErrorEnd(code: 440) => _exitReplaced,
            StreamErrorEnd() || SocketClosedEnd() || UnreadableFrameEnd() => 1,
          };
        }
      case PreKeysCounted() ||
          PreKeysUploaded() ||
          MarkedActive() ||
          NodeUnhandled() ||
          SenderKeyKept() ||
          OneTimePreKeyUsed() ||
          ReceiptArrived():
        break;
    }
  }
  for (final signal in signals) {
    await signal.cancel();
  }
  exit(code);
}

/// Records [message], and logs its shape, never its text. Throws when the
/// logbook didn't take it, so it is left on the server.
Future<void> _record(
  ReceivedMessage message,
  LinkedAccount account,
  LogbookWriter writer,
) async {
  final recording = await recordReceivedPart(message, account, writer.write);
  final what = switch (recording) {
    EntryRecorded(:final entry, :final id, :final already) =>
      '${already ? 'already recorded' : 'recorded'} as ${id.hex}: '
          '${entry.chat.isGroup ? 'group' : 'direct'}'
          '${entry.fromThisAccount ? ', this account' : ''}'
          '${entry.mentionsThisAccount ? ', mentions us' : ''}'
          '${entry.replyTo == null ? '' : ', a reply'}',
    NothingRecorded(writing: NoEntry()) => 'nothing to record',
    NothingRecorded(writing: EntryNotWritten(:final why)) =>
      'not recorded, acknowledged anyway: $why',
    NothingRecorded(writing: EntryWritten()) => 'not recorded',
  };
  _log('${message.id} part ${message.part} $what');
}

String _absolute(Map<String, String> env, String name) {
  final value = env[name] ?? '';
  if (!value.startsWith('/')) {
    stderr.writeln(
      value.isEmpty
          ? 'abort: $name not set'
          : 'abort: $name "$value" is not an absolute path',
    );
    exit(_exitMisconfigured);
  }
  return value;
}

void _log(String line) =>
    stdout.writeln('${DateTime.now().toUtc().toIso8601String()} $line');
