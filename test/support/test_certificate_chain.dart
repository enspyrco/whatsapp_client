import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/proto/waCert/WACert.pb.dart';

/// A noise certificate chain signed by [root], certifying [leafKey], valid
/// for an hour either side of [now]. The serials default to a valid chain;
/// pass others to build a broken one.
Future<Uint8List> signTestCertificateChain({
  required IdentityKeyPair root,
  required List<int> leafKey,
  required DateTime now,
  int intermediateIssuerSerial = 0,
  int intermediateSerial = 3,
  int leafIssuerSerial = 3,
}) async {
  final intermediate = await IdentityKeyPair.generate();
  final seconds = now.millisecondsSinceEpoch ~/ 1000;
  Future<CertChain_NoiseCertificate> sign(
    IdentityKeyPair signer,
    CertChain_NoiseCertificate_Details details,
  ) async {
    final bytes = details
      ..notBefore = Int64(seconds - 3600)
      ..notAfter = Int64(seconds + 3600);
    final encoded = bytes.writeToBuffer();
    return CertChain_NoiseCertificate()
      ..details = encoded
      ..signature = await signer.sign(encoded);
  }

  return (CertChain()
        ..intermediate = await sign(
          root,
          CertChain_NoiseCertificate_Details()
            ..serial = intermediateSerial
            ..issuerSerial = intermediateIssuerSerial
            ..key = intermediate.publicKey,
        )
        ..leaf = await sign(
          intermediate,
          CertChain_NoiseCertificate_Details()
            ..serial = 365
            ..issuerSerial = leafIssuerSerial
            ..key = leafKey,
        ))
      .writeToBuffer();
}
