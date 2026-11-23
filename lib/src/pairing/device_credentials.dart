import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../registration/registration.dart';
import 'linked_account.dart';

/// Everything a device must keep to log in again: its own keys, and once
/// linked, the account it belongs to.
final class DeviceCredentials {
  const DeviceCredentials(this.keys, {this.account});

  final DeviceKeys keys;

  /// Null until the phone links this device.
  final LinkedAccount? account;

  static const int _format = 1;

  static Future<DeviceCredentials> fromJson(JsonObject json) async {
    if (json.integer('format') != _format) {
      throw JsonFieldException('format', '$_format');
    }
    final account = json.objectOrNull('account');
    return DeviceCredentials(
      await DeviceKeys.fromJson(json.object('keys')),
      account: account == null ? null : LinkedAccount.fromJson(account),
    );
  }

  Future<JsonObject> toJson() async => JsonObject.of({
    'format': _format,
    'keys': await keys.toJson(),
    'account': ?account?.toJson(),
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
  /// owner-only before the secrets go into it.
  Future<void> save(DeviceCredentials credentials) async {
    await file.parent.create(recursive: true);
    final staging = File('${file.path}.new');
    await staging.writeAsString('');
    final chmod = await _run('chmod', ['600', staging.path]);
    if (chmod.exitCode != 0) {
      await staging.delete();
      throw FileSystemException(
        'could not make the credentials file owner-only: ${chmod.stderr}',
        staging.path,
      );
    }
    await staging.writeAsString(
      jsonEncode(await credentials.toJson()),
      flush: true,
    );
    await staging.rename(file.path);
  }
}
