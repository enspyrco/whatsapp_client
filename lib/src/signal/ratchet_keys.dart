// The Double Ratchet's key derivations. Ported from go.mau.fi/libsignal
// v0.2.3 keys/root, keys/chain and keys/message.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';

import 'json_bytes.dart';
import 'key_agreement.dart';

final _hmacSha256 = Hmac.sha256();

/// HKDF-SHA256 of [inputKeyMaterial]; an empty [salt] is HKDF's default,
/// 32 zero bytes, since HMAC pads a short key with zeros.
Future<Uint8List> hkdfSha256(
  List<int> inputKeyMaterial, {
  required List<int> salt,
  required String info,
  required int length,
}) async {
  final derived = await Hkdf(hmac: _hmacSha256, outputLength: length).deriveKey(
    secretKey: SecretKey(inputKeyMaterial),
    nonce: salt,
    info: info.codeUnits,
  );
  return Uint8List.fromList(await derived.extractBytes());
}

Future<Uint8List> hmacSha256(List<int> key, List<int> data) async {
  final mac = await _hmacSha256.calculateMac(data, secretKey: SecretKey(key));
  return Uint8List.fromList(mac.bytes);
}

/// The keys for one message: AES-256-CBC key, HMAC key and IV.
final class MessageKeys {
  const MessageKeys(this.cipherKey, this.macKey, this.iv, this.index);

  final Uint8List cipherKey;
  final Uint8List macKey;
  final Uint8List iv;

  /// The counter of the message these keys open.
  final int index;

  static MessageKeys fromJson(JsonObject json) => MessageKeys(
    json.value('cipherKey').asBytes(32),
    json.value('macKey').asBytes(32),
    json.value('iv').asBytes(16),
    _index(json),
  );

  JsonObject toJson() => JsonObject.of({
    'cipherKey': base64.encode(cipherKey),
    'macKey': base64.encode(macKey),
    'iv': base64.encode(iv),
    'index': index,
  });
}

int _index(JsonObject json) {
  final index = json.integer('index');
  if (index < 0) {
    throw JsonFieldException.at(
      json.path.named('index'),
      const WantedPhrase('a counter of 0 or more'),
    );
  }
  return index;
}

/// One step of a sending or receiving chain.
final class ChainKey {
  const ChainKey(this.key, this.index);

  final Uint8List key;
  final int index;

  static const _messageKeySeed = [0x01];
  static const _chainKeySeed = [0x02];

  Future<ChainKey> next() async =>
      ChainKey(await hmacSha256(key, _chainKeySeed), index + 1);

  static ChainKey fromJson(JsonObject json) =>
      ChainKey(json.value('key').asBytes(32), _index(json));

  JsonObject toJson() =>
      JsonObject.of({'key': base64.encode(key), 'index': index});

  Future<MessageKeys> messageKeys() async {
    final seed = await hmacSha256(key, _messageKeySeed);
    final keys = await hkdfSha256(
      seed,
      salt: const [],
      info: 'WhisperMessageKeys',
      length: 80,
    );
    return MessageKeys(
      Uint8List.sublistView(keys, 0, 32),
      Uint8List.sublistView(keys, 32, 64),
      Uint8List.sublistView(keys, 64, 80),
      index,
    );
  }
}

/// A root key and the chain it starts, from one Diffie-Hellman step.
typedef RootStep = ({Uint8List rootKey, ChainKey chainKey});

/// The next root key and a new chain at index 0, from [rootKey] and the
/// secret [ours] agrees with [theirRatchetKey].
Future<RootStep> stepRoot(
  Uint8List rootKey,
  Uint8List theirRatchetKey,
  KeyAgreement ours,
) async {
  final derived = await hkdfSha256(
    await ours.agree(theirRatchetKey),
    salt: rootKey,
    info: 'WhisperRatchet',
    length: 64,
  );
  return (
    rootKey: Uint8List.sublistView(derived, 0, 32),
    chainKey: ChainKey(Uint8List.sublistView(derived, 32, 64), 0),
  );
}
