// The sender keys this device holds: one record per sender per group,
// one owner-only JSON file each, in one folder.
import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../binary/jid.dart';
import '../storage/owner_only_files.dart';
import 'sender_keys.dart';
import 'signal_address.dart';

/// Whose sender key, in which group: libsignal's SenderKeyName.
final class SenderKeyName {
  const SenderKeyName._(this.group, this.sender);

  final UserAtServerJid group;
  final SignalAddress sender;

  /// The name for [sender]'s key in [chat], or null when [chat] is not a
  /// group or broadcast list (whatsmeow's IsGroup), or its user is not
  /// letters, digits and hyphens, as every group id is (old ones are
  /// `<creator>-<time>`), which keeps [fileName] inside its folder.
  static SenderKeyName? of(Jid chat, SignalAddress sender) => switch (chat) {
    UserAtServerJid(:final user, :final server)
        when (server == JidServer.group || server == JidServer.broadcast) &&
            _groupUser.hasMatch(user) =>
      SenderKeyName._(chat, sender),
    UserAtServerJid() ||
    DeviceJid() ||
    MessengerDeviceJid() ||
    InteropDeviceJid() => null,
  };

  static final _groupUser = RegExp(r'^[0-9A-Za-z-]+$');

  /// The group, a plus, then the sender: no part can hold a plus.
  String get fileName =>
      '${group.user}@${group.server.wire}+${sender.fileName}';

  @override
  bool operator ==(Object other) =>
      other is SenderKeyName && other.group == group && other.sender == sender;

  @override
  int get hashCode => Object.hash(group, sender);

  @override
  String toString() => '$sender in ${group.user}@${group.server.wire}';
}

/// Somewhere to keep sender keys, by whose and in which group.
abstract interface class SenderKeyStore {
  /// The record for [name], empty when there is none.
  Future<SenderKeyRecord> load(SenderKeyName name);

  /// Replaces the record for [name]; done when it is durable.
  Future<void> save(SenderKeyName name, SenderKeyRecord record);
}

final class SenderKeyFiles implements SenderKeyStore {
  SenderKeyFiles(this.folder, {ProgramRunner run = Process.run})
    : _files = OwnerOnlyFiles(run: run);

  final Directory folder;
  final OwnerOnlyFiles _files;

  File _file(SenderKeyName name) =>
      File('${folder.path}/${name.fileName}.json');

  @override
  Future<SenderKeyRecord> load(SenderKeyName name) async {
    final file = _file(name);
    if (!await file.exists()) return SenderKeyRecord.empty;
    return SenderKeyRecord.fromJson(
      JsonObject.decode(await file.readAsString()),
    );
  }

  /// Replaces the file in one step.
  @override
  Future<void> save(SenderKeyName name, SenderKeyRecord record) =>
      _files.replace(_file(name), jsonEncode(record.toJson()));
}
