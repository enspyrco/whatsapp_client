import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// The Noise protocol name, exactly 32 bytes, so it is the initial hash
/// itself rather than a hash of it.
final Uint8List noiseProtocolName = Uint8List.fromList(
  ascii.encode('Noise_XX_25519_AESGCM_SHA256\x00\x00\x00\x00'),
);

final _aesGcm = AesGcm.with256bits();
final _sha256 = Sha256();
final _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 64);

/// A ciphertext failed its AES-GCM tag: wrong key, wrong counter, or bytes
/// changed on the way.
/// The message a [NoiseDecryptException] was decrypting.
enum NoiseStage { serverStatic, certificate, transportFrame }

final class NoiseDecryptException implements Exception {
  const NoiseDecryptException(this.stage);

  final NoiseStage stage;

  @override
  String toString() => 'NoiseDecryptException: ${stage.name} failed its tag';
}

/// AES-256-GCM keyed once, with Noise's nonce: 8 zero bytes then a 32-bit
/// big-endian counter.
final class _CounterCipher {
  _CounterCipher(List<int> key) : _key = SecretKey(key);

  final SecretKey _key;
  int _counter = 0;

  Uint8List _nextNonce() {
    final nonce = Uint8List(12);
    ByteData.sublistView(nonce).setUint32(8, _counter);
    _counter = (_counter + 1) & 0xffffffff;
    return nonce;
  }

  Future<Uint8List> seal(List<int> plaintext, List<int> aad) async {
    final box = await _aesGcm.encrypt(
      plaintext,
      secretKey: _key,
      nonce: _nextNonce(),
      aad: aad,
    );
    return Uint8List.fromList([...box.cipherText, ...box.mac.bytes]);
  }

  /// The plaintext, or null when the tag does not match. The counter
  /// advances either way, as whatsmeow's does.
  Future<Uint8List?> open(Uint8List ciphertext, List<int> aad) async {
    final nonce = _nextNonce();
    if (ciphertext.length < 16) return null;
    final split = ciphertext.length - 16;
    try {
      return Uint8List.fromList(
        await _aesGcm.decrypt(
          SecretBox(
            Uint8List.sublistView(ciphertext, 0, split),
            nonce: nonce,
            mac: Mac(Uint8List.sublistView(ciphertext, split)),
          ),
          secretKey: _key,
          aad: aad,
        ),
      );
    } on SecretBoxAuthenticationError {
      return null;
    }
  }
}

Future<(Uint8List, Uint8List)> _extractAndExpand(
  List<int> salt,
  List<int> inputKeyMaterial,
) async {
  final derived = await _hkdf.deriveKey(
    secretKey: SecretKey(inputKeyMaterial),
    nonce: salt,
  );
  final bytes = Uint8List.fromList(await derived.extractBytes());
  return (bytes.sublist(0, 32), bytes.sublist(32));
}

/// The client side of WhatsApp's Noise_XX_25519_AESGCM_SHA256 handshake
/// state: a running transcript hash, a chaining key ("salt"), and the
/// current handshake cipher. Ported from whatsmeow's socket.NoiseHandshake.
final class NoiseHandshake {
  NoiseHandshake._(this._hash) : _salt = _hash, _cipher = _CounterCipher(_hash);

  Uint8List _hash;
  Uint8List _salt;
  _CounterCipher _cipher;

  /// Starts the transcript with the protocol name and the connection
  /// [header] (the 'WA' prologue sent before the first frame).
  static Future<NoiseHandshake> start(List<int> header) async {
    final handshake = NoiseHandshake._(noiseProtocolName);
    await handshake.authenticate(header);
    return handshake;
  }

  /// The transcript hash so far; exposed so tests can compare transcripts.
  Uint8List get transcriptHash => _hash;

  /// Mixes [data] into the transcript hash.
  Future<void> authenticate(List<int> data) async {
    _hash = Uint8List.fromList((await _sha256.hash([..._hash, ...data])).bytes);
  }

  /// Encrypts [plaintext] bound to the transcript, then mixes it in.
  Future<Uint8List> encrypt(List<int> plaintext) async {
    final ciphertext = await _cipher.seal(plaintext, _hash);
    await authenticate(ciphertext);
    return ciphertext;
  }

  /// Decrypts [ciphertext] bound to the transcript, then mixes it in.
  /// Throws [NoiseDecryptException] naming [stage] when the tag fails.
  Future<Uint8List> decrypt(Uint8List ciphertext, NoiseStage stage) async {
    final plaintext = await _cipher.open(ciphertext, _hash);
    if (plaintext == null) throw NoiseDecryptException(stage);
    await authenticate(ciphertext);
    return plaintext;
  }

  /// Mixes a Diffie-Hellman result into the keys: HKDF over the chaining
  /// key, the first half chaining on, the second keying a fresh cipher.
  Future<void> mixIntoKey(List<int> sharedSecret) async {
    final (salt, key) = await _extractAndExpand(_salt, sharedSecret);
    _salt = salt;
    _cipher = _CounterCipher(key);
  }

  /// Splits the chaining key into the transport's write and read keys.
  Future<NoiseTransport> finish() async {
    final (write, read) = await _extractAndExpand(_salt, const []);
    return NoiseTransport._(_CounterCipher(write), _CounterCipher(read));
  }

  /// The same split seen from the server's side: its write key is the
  /// client's read key.
  Future<NoiseTransport> finishAsResponder() async {
    final (clientWrite, clientRead) = await _extractAndExpand(_salt, const []);
    return NoiseTransport._(
      _CounterCipher(clientRead),
      _CounterCipher(clientWrite),
    );
  }
}

/// The ciphers for frames after the handshake: one per direction, each with
/// its own counter and no associated data.
final class NoiseTransport {
  NoiseTransport._(this._write, this._read);

  final _CounterCipher _write;
  final _CounterCipher _read;

  /// Encrypts the next outgoing frame.
  Future<Uint8List> encrypt(List<int> plaintext) =>
      _write.seal(plaintext, const []);

  /// Decrypts the next incoming frame; throws [NoiseDecryptException].
  Future<Uint8List> decrypt(Uint8List ciphertext) async =>
      await _read.open(ciphertext, const []) ??
      (throw const NoiseDecryptException(NoiseStage.transportFrame));
}
