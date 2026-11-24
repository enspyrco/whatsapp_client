// The Signal sessions this device has with others' devices, one owner-only
// JSON file each, named by address, in one folder.
import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../storage/owner_only_files.dart';
import 'signal_address.dart';
import 'signal_decrypter.dart';

/// Somewhere to keep Signal sessions, by the address they are with.
abstract interface class SignalSessionStore {
  /// The session with [address], or null when there is none.
  Future<SessionRecord?> load(SignalAddress address);

  /// Replaces the session with [address]; done when it is durable.
  Future<void> save(SignalAddress address, SessionRecord session);
}

final class SignalSessionFiles implements SignalSessionStore {
  SignalSessionFiles(this.folder, {ProgramRunner run = Process.run})
    : _files = OwnerOnlyFiles(run: run);

  final Directory folder;
  final OwnerOnlyFiles _files;

  File _file(SignalAddress address) =>
      File('${folder.path}/${address.fileName}.json');

  @override
  Future<SessionRecord?> load(SignalAddress address) async {
    final file = _file(address);
    if (!await file.exists()) return null;
    return SessionRecord.fromJson(JsonObject.decode(await file.readAsString()));
  }

  /// Replaces the file in one step.
  @override
  Future<void> save(SignalAddress address, SessionRecord session) =>
      _files.replace(_file(address), jsonEncode(session.toJson()));
}
