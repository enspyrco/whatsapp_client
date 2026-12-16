// The one folder that holds a linked device's state, and the lock that lets
// only one session at a time use it.
import 'dart:io';

import '../pairing/device_credentials.dart';
import '../signal/own_sender_key_files.dart';
import '../signal/sender_key_files.dart';
import '../signal/signal_session_files.dart';
import 'owner_only_files.dart';

/// A linked device's state folder, held by this process: its credentials,
/// its Signal sessions, and the sender keys it was given and made. Two sessions writing the same
/// Signal sessions would each step the ratchets from the same saved state
/// and overwrite the other's steps, so only [open] makes one, and it
/// refuses while anyone else holds the folder.
final class DeviceFolder {
  DeviceFolder._(this.folder, this._key, this._lock, this._run);

  final Directory folder;
  final String _key;
  final RandomAccessFile _lock;
  final ProgramRunner _run;
  bool _released = false;

  /// Folders this process holds. The OS lock belongs to the process, so it
  /// can't tell two holders in one process apart, and closing a second
  /// handle on the lock file would release the first one's lock.
  static final Set<String> _heldHere = {};

  /// [folder] held by this process, created owner-only if it doesn't
  /// exist; null when another process or this one already holds it. The
  /// OS drops the lock when the process ends, so a crash never leaves the
  /// folder held.
  static Future<DeviceFolder?> open(
    Directory folder, {
    ProgramRunner run = Process.run,
  }) async {
    await OwnerOnlyFiles(run: run).createFolder(folder);
    final key = await folder.resolveSymbolicLinks();
    if (!_heldHere.add(key)) return null;
    final RandomAccessFile lock;
    try {
      lock = await File('$key/lock').open(mode: FileMode.append);
    } on FileSystemException {
      _heldHere.remove(key);
      rethrow;
    }
    try {
      await lock.lock(FileLock.exclusive);
    } on FileSystemException {
      await lock.close();
      _heldHere.remove(key);
      return null;
    }
    return DeviceFolder._(Directory(key), key, lock, run);
  }

  CredentialsFile get credentials =>
      CredentialsFile(File('${folder.path}/device.json'), run: _run);

  SignalSessionFiles get sessions =>
      SignalSessionFiles(Directory('${folder.path}/sessions'), run: _run);

  SenderKeyFiles get senderKeys =>
      SenderKeyFiles(Directory('${folder.path}/sender_keys'), run: _run);

  OwnSenderKeyFiles get ownSenderKeys =>
      OwnSenderKeyFiles(Directory('${folder.path}/own_sender_keys'), run: _run);

  /// Lets another session open the folder. Nothing this handed out may be
  /// used after.
  Future<void> release() async {
    if (_released) return;
    _released = true;
    await _lock.close();
    _heldHere.remove(_key);
  }
}
