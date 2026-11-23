import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:protobuf/protobuf.dart';

import '../proto/waWa6/WAWebProtobufsWa6.pb.dart';
import 'frames.dart';
import 'noise.dart';
import 'server_certificate.dart';

/// Why the server's hello could not be used.
enum HandshakeFault {
  unreadableServerHello,
  incompleteServerHello,
  serverStaticLength,
}

final class NoiseHandshakeException implements Exception {
  const NoiseHandshakeException(this.fault);

  final HandshakeFault fault;

  @override
  String toString() => 'NoiseHandshakeException: ${fault.name}';
}

final _x25519 = X25519();

Future<Uint8List> _agree(SimpleKeyPair ours, List<int> theirs) async {
  final secret = await _x25519.sharedSecretKey(
    keyPair: ours,
    remotePublicKey: SimplePublicKey(theirs, type: KeyPairType.x25519),
  );
  return Uint8List.fromList(await secret.extractBytes());
}

/// Runs the client side of WhatsApp's Noise XX handshake over one frame
/// out ([sendFrame]) and one frame in ([receiveFrame]), and returns the
/// transport ciphers. Ported from whatsmeow's doHandshake.
///
/// -> e                  ClientHello carries only the ephemeral key,
/// <- e, ee, s, es       as whatsmeow sends it (no post-quantum fields).
/// -> s, se, payload     [payload] says who this client is.
Future<NoiseTransport> runClientHandshake({
  required void Function(Uint8List payload) sendFrame,
  required Future<Uint8List> Function() receiveFrame,
  required SimpleKeyPair noiseKey,
  required ClientPayload payload,
  DateTime Function() clock = DateTime.now,
  Uint8List? certificateRoot,
  SimpleKeyPair? ephemeral,
}) async {
  final ephemeralKey = ephemeral ?? await _x25519.newKeyPair();
  final ephemeralPublic = (await ephemeralKey.extractPublicKey()).bytes;

  final handshake = await NoiseHandshake.start(waConnectionHeader);
  await handshake.authenticate(ephemeralPublic);
  sendFrame(
    (HandshakeMessage()
          ..clientHello = (HandshakeMessage_ClientHello()
            ..ephemeral = ephemeralPublic))
        .writeToBuffer(),
  );

  final HandshakeMessage_ServerHello hello;
  try {
    hello = HandshakeMessage.fromBuffer(await receiveFrame()).serverHello;
  } on InvalidProtocolBufferException {
    throw const NoiseHandshakeException(HandshakeFault.unreadableServerHello);
  }
  if (hello.ephemeral.length != 32 ||
      !hello.hasStatic() ||
      !hello.hasPayload()) {
    throw const NoiseHandshakeException(HandshakeFault.incompleteServerHello);
  }

  await handshake.authenticate(hello.ephemeral);
  await handshake.mixIntoKey(await _agree(ephemeralKey, hello.ephemeral));
  final serverStatic = await handshake.decrypt(
    Uint8List.fromList(hello.static),
    NoiseStage.serverStatic,
  );
  if (serverStatic.length != 32) {
    throw const NoiseHandshakeException(HandshakeFault.serverStaticLength);
  }
  await handshake.mixIntoKey(await _agree(ephemeralKey, serverStatic));

  final certificate = await handshake.decrypt(
    Uint8List.fromList(hello.payload),
    NoiseStage.certificate,
  );
  await verifyServerCertificate(
    certificate,
    serverStatic,
    now: clock(),
    root: certificateRoot,
  );

  final encryptedStatic = await handshake.encrypt(
    (await noiseKey.extractPublicKey()).bytes,
  );
  await handshake.mixIntoKey(await _agree(noiseKey, hello.ephemeral));
  final encryptedPayload = await handshake.encrypt(payload.writeToBuffer());
  sendFrame(
    (HandshakeMessage()
          ..clientFinish = (HandshakeMessage_ClientFinish()
            ..static = encryptedStatic
            ..payload = encryptedPayload))
        .writeToBuffer(),
  );
  return handshake.finish();
}
