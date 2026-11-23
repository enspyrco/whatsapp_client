// WhatsAppConnection against a fake server that plays the responder side of
// the Noise XX handshake over an in-memory socket, with a certificate chain
// signed by a test root.
import 'dart:async';
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/noise/server_certificate.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';

final _pairDevice = Node(
  'iq',
  attributes: {'type': const TextValue('set'), 'id': const TextValue('42')},
  content: ChildrenContent([
    Node(
      'pair-device',
      content: ChildrenContent([
        Node('ref', content: BytesContent('2@abc'.codeUnits)),
      ]),
    ),
  ]),
);

void main() {
  late IdentityKeyPair root;
  late DeviceKeys keys;
  late FakeSocket socket;

  setUp(() async {
    root = await IdentityKeyPair.generate();
    keys = await DeviceKeys.generate();
    socket = FakeSocket();
  });

  Future<(WhatsAppConnection, ServerSide)> connect() async {
    final server = serveHandshake(socket, root);
    final connection = await WhatsAppConnection.open(
      noiseKey: keys.noiseKey,
      payload: await keys.registrationPayload(),
      connect: (_) async => socket,
      clock: () => fakeServerNow,
      certificateRoot: root.publicKey,
    );
    return (connection, await server);
  }

  test(
    'the server learns the noise key and the registration payload',
    () async {
      final (connection, server) = await connect();
      expect(
        server.clientNoiseKey,
        (await keys.noiseKey.extractPublicKey()).bytes,
      );
      expect(
        server.payload.writeToBuffer(),
        (await keys.registrationPayload()).writeToBuffer(),
      );
      expect(server.payload.devicePairingData.eIdent, keys.identity.publicKey);
      await connection.close();
    },
  );

  test('nodes travel both ways, compressed or not', () async {
    final (connection, server) = await connect();
    await server.sendCompressed(_pairDevice);
    expect(await connection.nodes.first, _pairDevice);

    final reply = Node('iq', attributes: {'id': const TextValue('42')});
    await connection.send(reply);
    expect(await server.receive(), reply);
    await connection.close();
  });

  test('a stream error ends the connection with its code', () async {
    final (connection, server) = await connect();
    await server.sendCompressed(
      Node(
        'stream:error',
        attributes: {'code': const TextValue('440')},
        content: ChildrenContent([
          Node('conflict', attributes: {'type': const TextValue('replaced')}),
        ]),
      ),
    );
    final end = await connection.ended;
    expect(end, isA<StreamErrorEnd>().having((e) => e.code, 'code', 440));
    expect(await connection.nodes.toList(), isEmpty);
    expect(socket.closed, isTrue);
  });

  test('a frame that fails its tag ends the connection', () async {
    final (connection, server) = await connect();
    await server.sendRaw(Uint8List(40));
    expect(await connection.ended, isA<UnreadableFrameEnd>());
  });

  test('a chain from another root is refused and the socket closed', () async {
    final server = serveHandshake(socket, await IdentityKeyPair.generate());
    unawaited(server.then((_) {}, onError: (Object _) {}));
    await expectLater(
      WhatsAppConnection.open(
        noiseKey: keys.noiseKey,
        payload: await keys.registrationPayload(),
        connect: (_) async => socket,
        clock: () => fakeServerNow,
        certificateRoot: root.publicKey,
      ),
      throwsA(
        isA<ServerCertificateException>().having(
          (e) => e.fault,
          'fault',
          CertificateFault.intermediateSignature,
        ),
      ),
    );
    expect(socket.closed, isTrue);
  });
}
