// A certificate chain WhatsApp's server sent on 23 Nov 2026 (leaf serial
// 365, intermediate serial 3), checked as whatsmeow's verifyServerCert does.
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/src/noise/server_certificate.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:test/test.dart';

import 'support/test_certificate_chain.dart';

Uint8List _hex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

final _chain = _hex(
  '0a770a3308ed0210031a20854edc10dcc6e57c90db2b91dc8b167249499e3f57'
  'c1c4e6e72323bdae26f27620d0f7e8d30628d0b181d906124047bda75045c9cc'
  '407d4e82aeb7819e9579a810680fe1e92d56b90efb56bac61b399aaf57cb3bb2'
  '104ad894eee7d8f63ce508029a27944638525a02f97030e50b12760a32080310'
  '001a201c51a9ac303994c6c8d0b92ea1878a533476599cc599fbea35997d9aa9'
  '0cce62208091aebe0628ffdeb7dc061240270f294648539fed4870e25054dd4e'
  '95983aba29189c2ba6c8eeda7055555f753740f5ec192ab64c26c26d6ade6d20'
  'b9f774aee37120a6b20395f53c66058507',
);

final _serverStatic = _hex(
  '854edc10dcc6e57c90db2b91dc8b167249499e3f57c1c4e6e72323bdae26f276',
);

/// When the chain was captured.
final _capturedAt = DateTime.fromMillisecondsSinceEpoch(1795409215 * 1000);

DateTime _at(int seconds) =>
    DateTime.fromMillisecondsSinceEpoch(seconds * 1000);

Matcher _refusedFor(CertificateFault fault) => throwsA(
  isA<ServerCertificateException>().having((e) => e.fault, 'fault', fault),
);

void main() {
  test('the captured chain verifies against WhatsApp\'s root', () async {
    await verifyServerCertificate(_chain, _serverStatic, now: _capturedAt);
  });

  test('it is valid from both notBefore up to the leaf\'s notAfter', () async {
    await verifyServerCertificate(_chain, _serverStatic, now: _at(1786395600));
    await verifyServerCertificate(_chain, _serverStatic, now: _at(1797282000));
  });

  test('another root refuses the intermediate', () async {
    final otherRoot = Uint8List.fromList(whatsAppCertificateRoot)..[0] ^= 1;
    await expectLater(
      verifyServerCertificate(
        _chain,
        _serverStatic,
        now: _capturedAt,
        root: otherRoot,
      ),
      _refusedFor(CertificateFault.intermediateSignature),
    );
  });

  test('a leaf that names a different key is refused', () async {
    final otherStatic = Uint8List.fromList(_serverStatic)..[5] ^= 1;
    await expectLater(
      verifyServerCertificate(_chain, otherStatic, now: _capturedAt),
      _refusedFor(CertificateFault.leafKeyIsNotServerStatic),
    );
  });

  test('outside the validity windows the chain is refused', () async {
    await expectLater(
      verifyServerCertificate(_chain, _serverStatic, now: _at(1797282001)),
      _refusedFor(CertificateFault.leafNotValidNow),
    );
    await expectLater(
      verifyServerCertificate(_chain, _serverStatic, now: _at(1741391999)),
      _refusedFor(CertificateFault.intermediateNotValidNow),
    );
    await expectLater(
      verifyServerCertificate(_chain, _serverStatic, now: _at(1804464000)),
      _refusedFor(CertificateFault.intermediateNotValidNow),
    );
  });

  test('a changed byte in either signature is refused', () async {
    // 0a 77 (leaf), 0a 33 + 51 bytes of details, 12 40, then its signature.
    const leafSignatureAt = 2 + 2 + 0x33 + 2;
    expect(_chain.sublist(leafSignatureAt - 2, leafSignatureAt), [0x12, 0x40]);
    final badLeaf = Uint8List.fromList(_chain)..[leafSignatureAt] ^= 1;
    await expectLater(
      verifyServerCertificate(badLeaf, _serverStatic, now: _capturedAt),
      _refusedFor(CertificateFault.leafSignature),
    );
    final badIntermediate = Uint8List.fromList(_chain)
      ..[_chain.length - 1] ^= 1;
    await expectLater(
      verifyServerCertificate(badIntermediate, _serverStatic, now: _capturedAt),
      _refusedFor(CertificateFault.intermediateSignature),
    );
  });

  group('a chain signed here', () {
    late IdentityKeyPair root;
    final leafKey = Uint8List.fromList(List.generate(32, (i) => i));
    final now = DateTime.utc(2026, 11, 23);
    setUp(() async => root = await IdentityKeyPair.generate());

    Future<void> check(Uint8List chain) =>
        verifyServerCertificate(chain, leafKey, now: now, root: root.publicKey);

    test('verifies when the serials line up', () async {
      await check(
        await signTestCertificateChain(root: root, leafKey: leafKey, now: now),
      );
    });

    test('an intermediate not issued by the root is refused', () async {
      final chain = await signTestCertificateChain(
        root: root,
        leafKey: leafKey,
        now: now,
        intermediateIssuerSerial: 1,
      );
      await expectLater(
        check(chain),
        _refusedFor(CertificateFault.intermediateIssuer),
      );
    });

    test('a leaf not issued by the intermediate is refused', () async {
      final chain = await signTestCertificateChain(
        root: root,
        leafKey: leafKey,
        now: now,
        leafIssuerSerial: 4,
      );
      await expectLater(check(chain), _refusedFor(CertificateFault.leafIssuer));
    });
  });

  test('bytes that are not a chain are malformed', () async {
    await expectLater(
      verifyServerCertificate(
        Uint8List.fromList([0xff, 0xff]),
        _serverStatic,
        now: _capturedAt,
      ),
      _refusedFor(CertificateFault.malformed),
    );
    await expectLater(
      verifyServerCertificate(Uint8List(0), _serverStatic, now: _capturedAt),
      _refusedFor(CertificateFault.malformed),
    );
  });
}
