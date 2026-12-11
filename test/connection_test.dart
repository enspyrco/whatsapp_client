// WhatsAppConnection against a fake server that plays the responder side of
// the Noise XX handshake over an in-memory socket, with a certificate chain
// signed by a test root.
import 'dart:async';
import 'dart:io';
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

  Node numbered(int n) => Node('iq', attributes: {'id': TextValue('$n')});

  test('sends not awaited between them arrive in order', () async {
    final (connection, server) = await connect();
    await Future.wait([
      for (var n = 0; n < 40; n++) connection.send(numbered(n)),
    ]);
    for (var n = 0; n < 40; n++) {
      expect(await server.receive(), numbered(n));
    }
    await connection.close();
  });

  test('a send after the connection ended is ConnectionClosed', () async {
    final (connection, _) = await connect();
    await connection.close();
    await expectLater(
      connection.send(numbered(1)),
      throwsA(isA<ConnectionClosed>().having((e) => e.cause, 'cause', null)),
    );
  });

  test('a peer-closed socket gives ConnectionClosed, not an error', () async {
    final (connection, _) = await connect();
    socket.closed = true;
    await expectLater(
      connection.send(numbered(1)),
      throwsA(
        isA<ConnectionClosed>().having(
          (e) => e.cause,
          'cause',
          isA<SocketClosed>(),
        ),
      ),
    );
    expect(await connection.ended, isA<SendFailedEnd>());
  });

  test('a failed write ends the connection and fails what was queued '
      'behind it', () async {
    final (connection, server) = await connect();
    await connection.send(numbered(1));
    socket.failNextSend = const SocketException('broken pipe');
    final failed = connection.send(numbered(2));
    final queued = connection.send(numbered(3));
    await expectLater(
      failed,
      throwsA(
        isA<ConnectionClosed>().having(
          (e) => e.cause,
          'cause',
          isA<SocketException>(),
        ),
      ),
    );
    await expectLater(queued, throwsA(isA<ConnectionClosed>()));
    expect(
      await connection.ended,
      isA<SendFailedEnd>().having(
        (e) => e.error,
        'error',
        isA<SocketException>(),
      ),
    );
    expect(await server.receive(), numbered(1));
    expect(socket.closed, isTrue);
  });

  test('a replaced stream error ends the connection as replaced', () async {
    final (connection, server) = await connect();
    await server.sendCompressed(_streamError('440', conflict: 'replaced'));
    final end = await connection.ended;
    expect(end, isA<StreamReplacedEnd>());
    expect('$end', contains('another machine'));
    expect(await connection.nodes.toList(), isEmpty);
    expect(socket.closed, isTrue);
  });

  group('a stream error is read as', () {
    test('replaced by its conflict type, whatever the code', () {
      expect(
        streamErrorEndOf(_streamError('409', conflict: 'replaced')),
        isA<StreamReplacedEnd>(),
      );
    });

    test('a removed device by 401 and device_removed', () {
      expect(
        streamErrorEndOf(_streamError('401', conflict: 'device_removed')),
        isA<DeviceRemovedEnd>(),
      );
    });

    test('its code alone when the conflict does not match', () {
      expect(
        streamErrorEndOf(_streamError('440')),
        isA<StreamErrorEnd>().having((e) => e.code, 'code', 440),
      );
      expect(
        streamErrorEndOf(_streamError('500', conflict: 'device_removed')),
        isA<StreamErrorEnd>().having((e) => e.code, 'code', 500),
      );
      expect(
        streamErrorEndOf(_streamError('515')),
        isA<StreamErrorEnd>().having((e) => e.code, 'code', 515),
      );
    });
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

  group('the real websocket', () {
    late HttpServer server;
    late Uri uri;
    final serverSockets = <WebSocket>[];

    setUp(() async {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.transform(WebSocketTransformer()).listen(serverSockets.add);
      uri = Uri.parse('ws://127.0.0.1:${server.port}');
    });

    tearDown(() async {
      for (final socket in serverSockets) {
        await socket.close();
      }
      serverSockets.clear();
      await server.close(force: true);
    });

    test('a send after its own close throws SocketClosed', () async {
      final socket = await connectWebSocket(uri);
      unawaited(socket.messages.drain<void>());
      await socket.close();
      expect(() => socket.send(Uint8List(1)), throwsA(isA<SocketClosed>()));
    });

    test('a send after the peer closed throws SocketClosed', () async {
      final socket = await connectWebSocket(uri);
      final done = socket.messages.drain<void>();
      await serverSockets.single.close();
      await done;
      expect(() => socket.send(Uint8List(1)), throwsA(isA<SocketClosed>()));
    });
  });
}

/// A `<stream:error>` with [code], and a `<conflict>` of [conflict] when
/// given.
Node _streamError(String code, {String? conflict}) => Node(
  'stream:error',
  attributes: {'code': TextValue(code)},
  content: conflict == null
      ? null
      : ChildrenContent([
          Node('conflict', attributes: {'type': TextValue(conflict)}),
        ]),
);
