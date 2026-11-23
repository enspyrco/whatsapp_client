// Where the tools keep this machine's device credentials, and how they
// save them so only the owner can read them.
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';

/// rw------- : the owner reads and writes, nobody else does anything.
const int _ownerReadWrite = 0x180;
const int _permissionBits = 0x1ff;

/// $XDG_STATE_HOME/intersyntactic/whatsapp/device.json, or
/// ~/.local/state/… when XDG_STATE_HOME is unset.
CredentialsFile deviceCredentialsFile(Map<String, String> environment) {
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
  return CredentialsFile(File('$base/intersyntactic/whatsapp/device.json'));
}

/// Saves [credentials], then reads back the file's mode and refuses,
/// deleting the file, unless only its owner can read it.
Future<void> saveOwnerOnly(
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
