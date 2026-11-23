// Links this machine to a WhatsApp account as a new linked device: shows
// rotating QR codes in the terminal until a phone scans one, saves the
// device's credentials owner-only, and logs in with them once.
//
//   dart run tool/link_device.dart
//
// The credentials go to $XDG_STATE_HOME/intersyntactic/whatsapp/device.json,
// or ~/.local/state/… when XDG_STATE_HOME is unset. An already linked
// device is left alone.
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_pairing.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';

import 'terminal_qr_code.dart';

/// rw------- : the owner reads and writes, nobody else does anything.
const int _ownerReadWrite = 0x180;
const int _permissionBits = 0x1ff;

const String _clearScreen = '\x1b[2J\x1b[H';

File _credentialsPath(Map<String, String> environment) {
  final stateHome = environment['XDG_STATE_HOME'];
  final home = environment['HOME'];
  final String base;
  if (stateHome != null && stateHome.isNotEmpty) {
    base = stateHome;
  } else if (home != null && home.isNotEmpty) {
    base = '$home/.local/state';
  } else {
    throw StateError('neither XDG_STATE_HOME nor HOME is set');
  }
  return File('$base/intersyntactic/whatsapp/device.json');
}

/// Saves [credentials], then reads back the file's mode and refuses the
/// link, deleting the file, unless only its owner can read it.
Future<void> _saveOwnerOnly(
  CredentialsFile file,
  DeviceCredentials credentials,
) async {
  await file.save(credentials);
  final mode = (await file.file.stat()).mode & _permissionBits;
  if (mode != _ownerReadWrite) {
    await file.file.delete();
    throw FileSystemException(
      'the credentials file came out mode ${mode.toRadixString(8)}, '
      'not 600, so it was deleted',
      file.file.path,
    );
  }
}

Future<void> main() async {
  final file = CredentialsFile(_credentialsPath(Platform.environment));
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
      save: (credentials) => _saveOwnerOnly(file, credentials),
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
            '(reason ${answer.reason ?? 'none given'}). If the phone removed '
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
