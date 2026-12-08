// One-time pre-key stores built the way a session builds them.
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';

/// [held] with [count] more keys made and accepted by the server.
Future<OneTimePreKeys> withUploaded(OneTimePreKeys held, int count) async {
  if (count == 0) return held;
  final (more, batch) = (await held.nextUpload(count))!;
  return more.uploaded([for (final key in batch) key.id]);
}

/// A store of [count] uploaded keys, ids 1 to [count].
Future<OneTimePreKeys> uploadedKeys(int count) =>
    withUploaded(OneTimePreKeys.none(), count);

/// The id the next key made in [held] gets.
Future<PreKeyId> nextFreshId(OneTimePreKeys held) async =>
    (await giveKey(held, testSender, DateTime.utc(2026))).$2.id;

/// [held] with a key given to [sender] at [at], which the limits allow.
Future<(OneTimePreKeys, OneTimePreKey)> giveKey(
  OneTimePreKeys held,
  SignalAddress sender,
  DateTime at, {
  GivenKeyLimits limits = defaultGivenKeyLimits,
}) async => switch (await held.giveTo(sender, at, limits: limits)) {
  KeyGiven(:final held, :final key) => (held, key),
  KeyNotGiven(:final refusal) => throw StateError('refused: $refusal'),
};

/// A sender device's address.
SignalAddress senderNumbered(int device) =>
    SignalAddress.parse('61400000009.$device')!;

final testSender = senderNumbered(1);
