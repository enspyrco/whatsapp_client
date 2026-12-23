// Links this machine to a WhatsApp account as a new linked device: shows
// rotating QR codes in the terminal until a phone scans one, saves the
// device's credentials owner-only, and logs in with them once.
// The phone lists it as "intersyntactic (<this machine's host name>)".
//
//   dart run tool/link_device.dart
//
// The credentials go to $XDG_STATE_HOME/intersyntactic/whatsapp/device.json,
// or ~/.local/state/… when XDG_STATE_HOME is unset. An already linked
// device is left alone.
import 'dart:io';

import 'package:whatsapp_client/whatsapp_client.dart';

import 'this_machines_device_folder.dart';
import 'terminal_qr_code.dart';

const String _clearScreen = '\x1b[2J\x1b[H';

Future<void> main() async {
  final device = await openThisMachinesDeviceFolder(Platform.environment);
  final file = device.credentials;
  final saved = await file.load();
  if (saved?.account case final account?) {
    stdout.writeln(
      'This device is already linked to ${account.phoneNumberJid}; '
      'its credentials are in ${file.file.path}. Nothing to do.',
    );
    return;
  }
  final keys = saved?.keys ?? await DeviceKeys.generate();

  var codesShown = 0;
  try {
    await for (final event in linkDevice(
      keys: keys,
      nameOnPhone: '$linkedDeviceName (${Platform.localHostname})',
      save: (credentials) => saveOwnerOnly(file, credentials),
    )) {
      switch (event) {
        case QrCodeReady(:final code, :final validFor):
          codesShown++;
          stdout
            ..write(_clearScreen)
            ..writeln(terminalQrCode(code))
            ..writeln()
            ..writeln(
              'On the phone: WhatsApp, Settings, Linked devices, '
              'Link a device, then scan this.',
            )
            ..writeln(
              'Code $codesShown; a new one replaces it in '
              '${validFor.inSeconds} seconds.',
            );
        case DeviceLinked(:final account):
          stdout
            ..write(_clearScreen)
            ..writeln('Linked to ${account.phoneNumberJid}.')
            ..writeln('  LID: ${account.lid}')
            ..writeln('  Phone platform: ${account.platform}')
            ..writeln('  Credentials: ${file.file.path} (mode 600)')
            ..writeln('The first login with them was accepted.');
        case QrCodesExpired():
          stdout.writeln(
            'No phone scanned a code in time. Run this again for new codes.',
          );
          exitCode = 1;
        case PairingRefusedHere(:final refusal):
          stdout.writeln(
            "The phone's link message did not check out "
            '(${refusal.text}). WhatsApp was told, and nothing was saved.',
          );
          exitCode = 1;
        case PairingConnectionLost(:final end, account: null):
          stdout.writeln(
            'The connection ended before a phone linked this device ($end).',
          );
          exitCode = 1;
        case PairingConnectionLost(:final end, :final account?):
          stdout.writeln(
            'The phone linked this device to ${account.phoneNumberJid} and '
            'the credentials are saved in ${file.file.path}, but the '
            'connection ended before the first login ($end).',
          );
          exitCode = 1;
        case FirstLoginRejected(:final answer):
          stdout.writeln(
            'WhatsApp refused the first login with the new credentials '
            '($answer). If the phone removed '
            'the device, delete ${file.file.path} and link again.',
          );
          exitCode = 1;
      }
    }
  } on Exception catch (error) {
    stdout.writeln('Linking stopped: $error');
    exitCode = 1;
  }
  // A QR code's lifetime timer can outlive the link; don't wait it out.
  exit(exitCode);
}
