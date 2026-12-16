// This device's own sender keys in memory, for tests.
import 'package:whatsapp_client/src/signal/own_sender_key.dart';
import 'package:whatsapp_client/src/signal/own_sender_key_files.dart';
import 'package:whatsapp_client/src/signal/sender_key_files.dart';

/// Notes each save in [log].
final class OwnSenderKeysInMemory implements OwnSenderKeyStore {
  OwnSenderKeysInMemory(this.log);

  final List<String> log;
  final Map<SenderKeyName, OwnSenderKey> held = {};

  @override
  Future<OwnSenderKey?> load(SenderKeyName name) async => held[name];

  @override
  Future<void> save(SenderKeyName name, OwnSenderKey key) async {
    log.add('own sender key $name');
    held[name] = key;
  }
}
