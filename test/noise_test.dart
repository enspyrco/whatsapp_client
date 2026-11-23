// The Noise handshake and transport checked byte for byte against
// whatsmeow's socket.NoiseHandshake (commit 19d6135), driven through the
// client's sequence of steps with fixed keys: private keys are the bytes
// 1..32 (client ephemeral), 33..64 (server ephemeral), 65..96 (client noise
// key) and 97..128 (server static).
import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:is_whatsapp_linked_device/src/noise/noise.dart';
import 'package:test/test.dart';

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

Uint8List _unhex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

List<int> _seq(int start) => List.generate(32, (i) => start + i);

final _x25519 = X25519();

Future<SimpleKeyPair> _pair(int start) =>
    _x25519.newKeyPairFromSeed(_seq(start));

Future<List<int>> _publicOf(int start) async =>
    (await (await _pair(start)).extractPublicKey()).bytes;

Future<List<int>> _agree(int ours, int theirs) async {
  final secret = await _x25519.sharedSecretKey(
    keyPair: await _pair(ours),
    remotePublicKey: SimplePublicKey(
      await _publicOf(theirs),
      type: KeyPairType.x25519,
    ),
  );
  return secret.extractBytes();
}

const _waHeader = [0x57, 0x41, 6, 3];

void main() {
  test('the handshake transcript matches whatsmeow', () async {
    final handshake = await NoiseHandshake.start(_waHeader);
    expect(
      _hex(handshake.transcriptHash),
      'ffff0c9267310966f1311170c04b38c79504285bf5edf763e5c946492a50a755',
    );

    await handshake.authenticate(await _publicOf(1));
    await handshake.authenticate(await _publicOf(33));
    expect(
      _hex(handshake.transcriptHash),
      'b61bd517e2c88d738edcb01ca12fdc0a586fd267c44efb269b362ce7108f2099',
    );

    await handshake.mixIntoKey(await _agree(1, 33));
    expect(
      _hex(await handshake.encrypt(await _publicOf(97))),
      '404d4dfae86b419d04388a2c2fb9690bad57ed5f9e8dd42e8e15c7d531222c2f1428c9eeaeedc9443f771c56dde2f700',
    );
    expect(
      _hex(handshake.transcriptHash),
      '28295eab775bc7d948cf4b902898186e78408fa4e8491d48f8881244b210e378',
    );

    await handshake.mixIntoKey(await _agree(1, 97));
    expect(
      _hex(await handshake.encrypt(utf8.encode('certificate chain'))),
      '6bd0f9cf73c1fed3db719970ce4c40f53522eaf13b770bf0acd4685f690cd30741',
    );
    expect(
      _hex(await handshake.encrypt(utf8.encode('second under same key'))),
      'ea9f83931c0e018937d3115253a764bf5077bc0ac08771b869ec81819dac0bf853ef3e56c1',
    );

    await handshake.mixIntoKey(await _agree(65, 33));
    expect(
      _hex(await handshake.encrypt(await _publicOf(65))),
      'e65448a65a84fe765f5b7e77548a8cdcd7a1e1ca12a16867eddf538c9dec6f1cab0b4019cc865e505efb1dbab9f8a33b',
    );
    expect(
      _hex(handshake.transcriptHash),
      'c7516a5f839c6eab77d692e718a44ad3a7d18dff0fb310db5b5e5ee3bb470296',
    );

    final transport = await handshake.finish();
    expect(
      _hex(await transport.encrypt(utf8.encode('frame zero'))),
      'c1eaf6db0afd623965aeb79391e42c278121154af6adc08d9fe3',
    );
    expect(
      _hex(await transport.encrypt(utf8.encode('frame one'))),
      'cf09b96bcbef854e7dc8177c8d131a760f5af4ccf2f77344c2',
    );
    expect(
      utf8.decode(
        await transport.decrypt(
          _unhex('137f02382a70208e079e6f202f9de6f62ccecbd80f52975a381bd7'),
        ),
      ),
      'from server',
    );
    expect(
      utf8.decode(
        await transport.decrypt(
          _unhex('c2225a4dfc46f06abebbea2570ae8bde136155bec1'),
        ),
      ),
      'again',
    );
  });

  test('a handshake decrypts what its twin encrypted, and only that', () async {
    final sender = await NoiseHandshake.start(_waHeader);
    final receiver = await NoiseHandshake.start(_waHeader);
    for (final side in [sender, receiver]) {
      await side.mixIntoKey(await _agree(1, 33));
    }
    final ciphertext = await sender.encrypt([1, 2, 3]);
    final tampered = Uint8List.fromList(ciphertext)..[0] ^= 1;
    await expectLater(
      receiver.decrypt(tampered, NoiseStage.serverStatic),
      throwsA(isA<NoiseDecryptException>()),
    );

    // The failed attempt used counter 0, so a fresh twin is needed.
    final fresh = await NoiseHandshake.start(_waHeader);
    await fresh.mixIntoKey(await _agree(1, 33));
    expect(await fresh.decrypt(ciphertext, NoiseStage.serverStatic), [1, 2, 3]);
    expect(_hex(fresh.transcriptHash), _hex(sender.transcriptHash));
  });

  test('a transport frame with a bad tag is refused', () async {
    final handshake = await NoiseHandshake.start(_waHeader);
    final transport = await handshake.finish();
    await expectLater(
      transport.decrypt(Uint8List(20)),
      throwsA(isA<NoiseDecryptException>()),
    );
    await expectLater(
      transport.decrypt(Uint8List(3)),
      throwsA(isA<NoiseDecryptException>()),
    );
  });
}
