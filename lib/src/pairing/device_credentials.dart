import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import '../registration/registration.dart';
import '../signal/one_time_pre_keys.dart';
import '../storage/owner_only_files.dart';
import 'account.dart';

/// Everything a device must keep to log in again and to be written to: its
/// own keys, once linked the account it belongs to, and the private halves
/// of its one-time pre-keys.
final class DeviceCredentials {
  DeviceCredentials(this.keys, {this.account, OneTimePreKeys? oneTimePreKeys})
    : oneTimePreKeys = oneTimePreKeys ?? OneTimePreKeys.none();

  final DeviceKeys keys;

  /// Null until the phone links this device.
  final Account? account;

  final OneTimePreKeys oneTimePreKeys;

  DeviceCredentials withOneTimePreKeys(OneTimePreKeys preKeys) =>
      DeviceCredentials(keys, account: account, oneTimePreKeys: preKeys);

  /// Only this format is read: a credentials file lives as long as its
  /// link, so an older one means linking again.
  static const int _format = 3;

  static Future<DeviceCredentials> fromJson(JsonObject json) async {
    if (json.integer('format') != _format) {
      throw JsonFieldException.at(
        json.path.named('format'),
        const WantedPhrase('$_format'),
      );
    }
    final account = json.objectOrNull('account');
    return DeviceCredentials(
      await DeviceKeys.fromJson(json.object('keys')),
      account: account == null ? null : Account.fromJson(account),
      oneTimePreKeys: await OneTimePreKeys.fromJson(
        json.object('oneTimePreKeys'),
      ),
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
  CredentialsFile(this.file, {ProgramRunner run = Process.run})
    : _files = OwnerOnlyFiles(run: run);

  final File file;
  final OwnerOnlyFiles _files;

  /// The saved credentials, or null when nothing has been saved.
  Future<DeviceCredentials?> load() async {
    if (!await file.exists()) return null;
    return DeviceCredentials.fromJson(
      JsonObject.decode(await file.readAsString()),
    );
  }

  /// Replaces the file in one step, owner-only: see [OwnerOnlyFiles].
  Future<void> save(DeviceCredentials credentials) async =>
      _files.replace(file, jsonEncode(await credentials.toJson()));
}
