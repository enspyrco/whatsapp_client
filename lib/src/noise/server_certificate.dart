import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import '../crypto/xeddsa.dart';
import '../proto/waCert/WACert.pb.dart';

/// WhatsApp's certificate root: the XEdDSA key that signs every
/// intermediate noise certificate.
final Uint8List whatsAppCertificateRoot = Uint8List.fromList([
  0x14, 0x23, 0x75, 0x57, 0x4d, 0x0a, 0x58, 0x71, //
  0x66, 0xaa, 0xe7, 0x1e, 0xbe, 0x51, 0x64, 0x37,
  0xc4, 0xa2, 0x8b, 0x73, 0xe3, 0x69, 0x5c, 0x6c,
  0xe1, 0xf7, 0xf9, 0x54, 0x5d, 0xa8, 0xee, 0x6b,
]);

/// The serial the root signs intermediates as.
const int _rootSerial = 0;

/// Why a server's certificate chain was refused.
enum CertificateFault {
  malformed,
  intermediateSignature,
  intermediateIssuer,
  intermediateNotValidNow,
  leafSignature,
  leafIssuer,
  leafNotValidNow,
  leafKeyIsNotServerStatic,
}

final class ServerCertificateException implements Exception {
  const ServerCertificateException(this.fault);

  final CertificateFault fault;

  @override
  String toString() => 'ServerCertificateException: ${fault.name}';
}

/// Checks the chain the server sent in its hello: [root] signed the
/// intermediate, the intermediate signed the leaf, both are valid at [now],
/// and the leaf certifies [serverStatic], the key the server just proved it
/// holds. Throws [ServerCertificateException]. Mirrors whatsmeow's
/// verifyServerCert.
Future<void> verifyServerCertificate(
  Uint8List chainBytes,
  Uint8List serverStatic, {
  required DateTime now,
  Uint8List? root,
}) async {
  final CertChain chain;
  final CertChain_NoiseCertificate_Details intermediate;
  final CertChain_NoiseCertificate_Details leaf;
  try {
    chain = CertChain.fromBuffer(chainBytes);
    intermediate = CertChain_NoiseCertificate_Details.fromBuffer(
      chain.intermediate.details,
    );
    leaf = CertChain_NoiseCertificate_Details.fromBuffer(chain.leaf.details);
  } on InvalidProtocolBufferException {
    throw const ServerCertificateException(CertificateFault.malformed);
  }
  if (!chain.intermediate.hasDetails() ||
      chain.intermediate.signature.length != 64 ||
      !chain.leaf.hasDetails() ||
      chain.leaf.signature.length != 64) {
    throw const ServerCertificateException(CertificateFault.malformed);
  }

  if (!await xeddsaVerify(
    root ?? whatsAppCertificateRoot,
    chain.intermediate.details,
    Uint8List.fromList(chain.intermediate.signature),
  )) {
    throw const ServerCertificateException(
      CertificateFault.intermediateSignature,
    );
  }
  if (intermediate.issuerSerial != _rootSerial) {
    throw const ServerCertificateException(CertificateFault.intermediateIssuer);
  }
  if (intermediate.key.length != 32) {
    throw const ServerCertificateException(CertificateFault.malformed);
  }
  if (!_validAt(intermediate, now)) {
    throw const ServerCertificateException(
      CertificateFault.intermediateNotValidNow,
    );
  }

  if (!await xeddsaVerify(
    Uint8List.fromList(intermediate.key),
    chain.leaf.details,
    Uint8List.fromList(chain.leaf.signature),
  )) {
    throw const ServerCertificateException(CertificateFault.leafSignature);
  }
  if (leaf.issuerSerial != intermediate.serial) {
    throw const ServerCertificateException(CertificateFault.leafIssuer);
  }
  if (!_sameBytes(leaf.key, serverStatic)) {
    throw const ServerCertificateException(
      CertificateFault.leafKeyIsNotServerStatic,
    );
  }
  if (!_validAt(leaf, now)) {
    throw const ServerCertificateException(CertificateFault.leafNotValidNow);
  }
}

bool _validAt(CertChain_NoiseCertificate_Details details, DateTime now) {
  final seconds = now.millisecondsSinceEpoch ~/ 1000;
  return seconds >= details.notBefore.toInt() &&
      seconds <= details.notAfter.toInt();
}

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var difference = 0;
  for (var i = 0; i < a.length; i++) {
    difference |= a[i] ^ b[i];
  }
  return difference == 0;
}
