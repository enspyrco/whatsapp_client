// This device's own sender keys: one per group, one owner-only JSON file
// each, in one folder. They are kept apart from the keys other senders
// gave this device because these hold the private signing key.
import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../storage/owner_only_files.dart';
import 'own_sender_key.dart';
import 'sender_key_files.dart';

/// Somewhere to keep this device's own sender keys, by group and by the
/// address it sends as.
abstract interface class OwnSenderKeyStore {
  /// The key for [name], or null when none has been made.
  Future<OwnSenderKey?> load(SenderKeyName name);

  /// Replaces the key for [name]; done when it is durable.
  Future<void> save(SenderKeyName name, OwnSenderKey key);
}

final class OwnSenderKeyFiles implements OwnSenderKeyStore {
  OwnSenderKeyFiles(this.folder, {ProgramRunner run = Process.run})
    : _files = OwnerOnlyFiles(run: run);

  final Directory folder;
  final OwnerOnlyFiles _files;

  File _file(SenderKeyName name) =>
      File('${folder.path}/${name.fileName}.json');

  @override
  Future<OwnSenderKey?> load(SenderKeyName name) async {
    final file = _file(name);
    if (!await file.exists()) return null;
    return OwnSenderKey.fromJson(JsonObject.decode(await file.readAsString()));
  }

  /// Replaces the file in one step.
  @override
  Future<void> save(SenderKeyName name, OwnSenderKey key) =>
      _files.replace(_file(name), jsonEncode(key.toJson()));
}
