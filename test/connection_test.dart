// WhatsAppConnection against a fake server that plays the responder side of
// the Noise XX handshake over an in-memory socket, with a certificate chain
// signed by a test root.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/connection/connection.dart';
import 'package:whatsapp_client/src/crypto/xeddsa.dart';
import 'package:whatsapp_client/src/noise/server_certificate.dart';
import 'package:whatsapp_client/src/registration/registration.dart';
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

  test('a failed read ends the connection with what failed', () async {
    final (connection, _) = await connect();
    const reset = SocketException('connection reset');
    socket.toClient.addError(reset);
    expect(
      await connection.ended,
      isA<SocketFailedEnd>().having((e) => e.error, 'error', reset),
    );
    expect(await connection.nodes.toList(), isEmpty);
    expect(socket.closed, isTrue);
  });

  group('a socket error as text leaves out the address and port', () {
    for (final (name, message, system, expected) in [
      (
        'a reset',
        'Connection reset',
        'Connection reset',
        'Connection reset '
            '(errno 104)',
      ),
      (
        'a failed write',
        'Write failed',
        'Broken pipe',
        'Write failed: '
            'Broken pipe (errno 104)',
      ),
      ('an error without a system error', 'closed', null, 'closed'),
    ]) {
      test(name, () {
        final error = SocketException(
          message,
          osError: system == null ? null : OSError(system, 104),
          address: InternetAddress.loopbackIPv4,
          port: 46342,
        );
        expect('${SocketFailedEnd(error)}', 'socket failed: $expected');
        expect('${SendFailedEnd(error)}', 'send failed: $expected');
        expect('${ConnectionClosed(error)}', 'connection closed: $expected');
      });
    }

    test('and any other error is printed as it is', () {
      const error = TlsException('bad certificate');
      expect('${const SocketFailedEnd(error)}', 'socket failed: $error');
    });
  });

  test('a read that fails during the handshake is what open throws', () async {
    const reset = SocketException('connection reset');
    socket.toClient.addError(reset);
    await expectLater(
      WhatsAppConnection.open(
        noiseKey: keys.noiseKey,
        payload: await keys.registrationPayload(),
        connect: (_) async => socket,
      ),
      throwsA(reset),
    );
    expect(socket.closed, isTrue);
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

    test('a 1002 the server sends is a close, not an error', () async {
      final socket = await connectWebSocket(uri);
      final done = socket.messages.drain<void>();
      await serverSockets.single.close(WebSocketStatus.protocolError);
      await done;
      expect(socket.closeCode, WebSocketStatus.protocolError);
    });
  });

  group('a websocket whose TCP connection', () {
    late ServerSocket server;
    late Uri uri;
    late Future<Socket> upgraded;

    setUp(() async {
      server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      uri = Uri.parse('ws://127.0.0.1:${server.port}');
      upgraded = server.first.then(_upgradeToWebSocket);
    });

    tearDown(() => server.close());

    test('is reset ends its messages with the reset', () async {
      final socket = await connectWebSocket(uri);
      final messages = expectLater(
        socket.messages,
        emitsInOrder([
          [7],
          emitsError(
            isA<SocketException>().having(
              (e) => e.osError?.message,
              'osError.message',
              'Connection reset by peer',
            ),
          ),
          emitsDone,
        ]),
      );
      final serverEnd = await upgraded;
      serverEnd.add([0x82, 1, 7]); // a binary frame holding the byte 7
      await serverEnd.flush();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      _reset(serverEnd);
      await messages;
    });

    test('ends with no close frame ends its messages with 1006', () async {
      final socket = await connectWebSocket(uri);
      final done = socket.messages.drain<void>();
      (await upgraded).destroy();
      await done;
      expect(socket.closeCode, WebSocketStatus.abnormalClosure);
    });
  });
}

/// Reads the client's upgrade request on [socket] and accepts it, leaving
/// the raw socket in the test's hands.
Future<Socket> _upgradeToWebSocket(Socket socket) async {
  final request = StringBuffer();
  final read = Completer<void>();
  socket.listen((bytes) {
    request.write(String.fromCharCodes(bytes));
    if (!read.isCompleted && '$request'.contains('\r\n\r\n')) read.complete();
  }, onError: (Object _) {});
  await read.future;
  final key = RegExp(
    r'sec-websocket-key: *(\S+)',
    caseSensitive: false,
  ).firstMatch('$request')!.group(1)!;
  final accept = base64.encode(
    sha1.convert('${key}258EAFA5-E914-47DA-95CA-C5AB0DC85B11'.codeUnits).bytes,
  );
  socket.write(
    'HTTP/1.1 101 Switching Protocols\r\n'
    'Connection: Upgrade\r\n'
    'Upgrade: websocket\r\n'
    'Sec-WebSocket-Accept: $accept\r\n\r\n',
  );
  await socket.flush();
  return socket;
}

/// Closes [socket] with a TCP reset: SO_LINGER on, for no time.
void _reset(Socket socket) {
  final soLinger = Platform.isMacOS ? 0x80 : 13;
  final onForNoTime = Int32List.fromList([1, 0]).buffer.asUint8List();
  socket
    ..setRawOption(
      RawSocketOption(RawSocketOption.levelSocket, soLinger, onForNoTime),
    )
    ..destroy();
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
