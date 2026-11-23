// Logs this machine's linked device in with its saved credentials, tops up
// its pre-keys on WhatsApp's server, marks it active, and stays connected
// for a while, printing what happens. Node contents are never printed:
// only each unhandled node's tag, type and sender.
//
//   dart run tool/log_in.dart [minutes]     (default 2; Ctrl-C ends it early)
//
// Never run it while another client is logged in with the same
// credentials: the second login makes the server end the first (440).
import 'dart:async';
import 'dart:io';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';

import 'device_credentials_file.dart';

String _attribute(Node node, String name) => switch (node.attributes[name]) {
  TextValue(:final text) => text,
  JidValue(:final jid) => '$jid',
  null => '-',
};

Future<void> main(List<String> arguments) async {
  final minutes = arguments.isEmpty ? 2 : int.tryParse(arguments.first);
  if (minutes == null || minutes < 1) {
    stderr.writeln('usage: log_in [minutes]');
    exit(64);
  }
  final file = deviceCredentialsFile(Platform.environment);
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
  final session = await LinkedSession.start(
    credentials: saved,
    save: (credentials) => saveOwnerOnly(file, credentials),
  );
  final stop = Timer(Duration(minutes: minutes), session.close);
  final interrupted = ProcessSignal.sigint.watch().listen((_) {
    stdout.writeln('Closing.');
    unawaited(session.close());
  });

  final unhandled = <String, int>{};
  await for (final event in session.events) {
    final now = DateTime.now().toIso8601String().substring(11, 19);
    switch (event) {
      case LoggedIn():
        stdout.writeln('$now logged in');
      case LoginRefused(:final answer):
        stdout.writeln(
          '$now login refused (reason ${answer.reason ?? 'none given'})',
        );
        if (answer.deviceRemoved) {
          stdout.writeln(
            'The phone removed this device. Delete ${file.file.path} '
            'and link again.',
          );
        }
        exitCode = 1;
      case PreKeysCounted(:final onServer, :final heldHere):
        stdout.writeln(
          '$now pre-keys: $onServer on the server, $heldHere uploaded from here',
        );
      case PreKeysUploaded(:final count, :final first, :final last):
        stdout.writeln('$now uploaded $count pre-keys, ids $first to $last');
      case MarkedActive():
        stdout.writeln('$now marked active');
      case NodeUnhandled(:final node):
        final kind = '${node.tag}/${_attribute(node, 'type')}';
        unhandled[kind] = (unhandled[kind] ?? 0) + 1;
        stdout.writeln(
          '$now not handled yet: <$kind> from ${_attribute(node, 'from')}',
        );
      case SessionTrouble(:final doing, :final error):
        stdout.writeln('$now trouble $doing: $error');
        exitCode = 1;
      case SessionEnded(:final end):
        stdout.writeln('$now ended: $end');
        if (end is StreamErrorEnd) exitCode = 1;
    }
  }
  stop.cancel();
  await interrupted.cancel();
  if (unhandled.isNotEmpty) {
    stdout.writeln('Not handled yet, by kind: $unhandled');
  }
  exit(exitCode);
}
