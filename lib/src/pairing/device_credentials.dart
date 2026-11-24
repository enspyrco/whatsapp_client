import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../registration/registration.dart';
import '../signal/one_time_pre_keys.dart';
import 'linked_account.dart';

/// Everything a device must keep to log in again and to be written to: its
/// own keys, once linked the account it belongs to, and the private halves
/// of its one-time pre-keys.
final class DeviceCredentials {
  DeviceCredentials(this.keys, {this.account, OneTimePreKeys? oneTimePreKeys})
    : oneTimePreKeys = oneTimePreKeys ?? OneTimePreKeys.none();

  final DeviceKeys keys;

  /// Null until the phone links this device.
  final LinkedAccount? account;

  final OneTimePreKeys oneTimePreKeys;

  DeviceCredentials withOneTimePreKeys(OneTimePreKeys preKeys) =>
      DeviceCredentials(keys, account: account, oneTimePreKeys: preKeys);

  /// Format 2 added the one-time pre-keys; a format-1 file has none.
  static const int _format = 2;
  static const int _formatBeforePreKeys = 1;

  static Future<DeviceCredentials> fromJson(JsonObject json) async {
    final format = json.integer('format');
    if (format != _format && format != _formatBeforePreKeys) {
      throw JsonFieldException('format', '$_formatBeforePreKeys or $_format');
    }
    final account = json.objectOrNull('account');
    final preKeys = json.objectOrNull('oneTimePreKeys');
    return DeviceCredentials(
      await DeviceKeys.fromJson(json.object('keys')),
      account: account == null ? null : LinkedAccount.fromJson(account),
      oneTimePreKeys: preKeys == null
          ? null
          : await OneTimePreKeys.fromJson(preKeys),
    );
  }

  Future<JsonObject> toJson() async => JsonObject.of({
    'format': _format,
    'keys': await keys.toJson(),
    'account': ?account?.toJson(),
    'oneTimePreKeys': await oneTimePreKeys.toJson(),
  });
}

/// Keeps [DeviceCredentials] in one JSON file that only its owner can read.
final class CredentialsFile {
  CredentialsFile(this.file, {this._run = Process.run});

  final File file;
  final Future<ProcessResult> Function(String, List<String>) _run;

  /// The saved credentials, or null when nothing has been saved.
  Future<DeviceCredentials?> load() async {
    if (!await file.exists()) return null;
    return DeviceCredentials.fromJson(
      JsonObject.decode(await file.readAsString()),
    );
  }

  /// Replaces the file in one step, so a crash leaves the old credentials
  /// or the new ones, never half of either. The new file is made
  /// owner-only before the secrets go into it, and so is its folder when
  /// this creates it; a folder that already exists keeps its mode.
  Future<void> save(DeviceCredentials credentials) async {
    final folder = file.parent;
    if (!await folder.exists()) {
      await folder.create(recursive: true);
      await _ownerOnly('700', folder.path);
    }
    final staging = File('${file.path}.new');
    await staging.writeAsString('');
    try {
      await _ownerOnly('600', staging.path);
    } on FileSystemException {
      await staging.delete();
      rethrow;
    }
    await staging.writeAsString(
      jsonEncode(await credentials.toJson()),
      flush: true,
    );
    await staging.rename(file.path);
  }

  Future<void> _ownerOnly(String mode, String path) async {
    final chmod = await _run('chmod', [mode, path]);
    if (chmod.exitCode != 0) {
      throw FileSystemException(
        'could not make it owner-only: ${chmod.stderr}',
        path,
      );
    }
  }
}
