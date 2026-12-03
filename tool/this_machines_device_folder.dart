// Where the tools keep this machine's linked device, and how they save its
// credentials so only the owner can read them.
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/storage/linked_device_folder.dart';

/// rw------- : the owner reads and writes, nobody else does anything.
const int _ownerReadWrite = 0x180;
const int _permissionBits = 0x1ff;

/// $XDG_STATE_HOME/intersyntactic/whatsapp, or ~/.local/state/… when
/// XDG_STATE_HOME is unset, held by this process. Exits when another
/// process holds it.
Future<LinkedDeviceFolder> openThisMachinesDeviceFolder(
  Map<String, String> environment,
) async {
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
  final folder = Directory('$base/intersyntactic/whatsapp');
  final held = await LinkedDeviceFolder.open(folder);
  if (held == null) {
    stderr.writeln(
      '${folder.path} is in use by another session of this linked device; '
      'stop it first.',
    );
    exit(75); // EX_TEMPFAIL
  }
  return held;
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
