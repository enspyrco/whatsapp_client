// WhatsAppConnection against a fake server that plays the responder side of
// the Noise XX handshake over an in-memory socket, with a certificate chain
// signed by a test root.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/noise/frames.dart';
import 'package:is_whatsapp_linked_device/src/noise/noise.dart';
import 'package:is_whatsapp_linked_device/src/noise/server_certificate.dart';
import 'package:is_whatsapp_linked_device/src/proto/waWa6/WAWebProtobufsWa6.pb.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';
import 'package:test/test.dart';

import 'support/test_certificate_chain.dart';

final _x25519 = X25519();
final _now = DateTime.utc(2026, 11, 23);

Future<Uint8List> _agree(SimpleKeyPair ours, List<int> theirs) async {
  final secret = await _x25519.sharedSecretKey(
    keyPair: ours,
    remotePublicKey: SimplePublicKey(theirs, type: KeyPairType.x25519),
  );
  return Uint8List.fromList(await secret.extractBytes());
}

/// The client's end of an in-memory websocket; the test holds the other.
final class _FakeSocket implements MessageSocket {
  final StreamController<List<int>> toClient = StreamController();
  final StreamController<Uint8List> fromClient = StreamController();
  bool closed = false;

  @override
  Stream<List<int>> get messages => toClient.stream;

  @override
  void send(Uint8List message) => fromClient.add(message);

  @override
  Future<void> close() async {
    closed = true;
    unawaited(toClient.close());
    unawaited(fromClient.close());
  }

  @override
  int? get closeCode => null;
}

/// What the fake server learned from the client, and how to talk back.
final class _ServerSide {
  _ServerSide(
    this.clientNoiseKey,
    this.payload,
    this._transport,
    this._socket,
    this._frames,
  );

  final Uint8List clientNoiseKey;
  final ClientPayload payload;
  final NoiseTransport _transport;
  final _FakeSocket _socket;
  final StreamIterator<Uint8List> _frames;
  final FrameWriter _writer = FrameWriter(const []);

  /// Sends [node] zlib-compressed (flags byte 2), as the server may.
  Future<void> sendCompressed(Node node) async {
    final body = encodeBinaryNode(node).sublist(1);
    await sendRaw(await _transport.encrypt([2, ...zlib.encode(body)]));
  }

  Future<void> sendRaw(List<int> frame) async =>
      _socket.toClient.add(_writer.frame(frame));

  Future<Node> receive() async {
    if (!await _frames.moveNext()) throw StateError('client went away');
    return decodeBinaryNode(await _transport.decrypt(_frames.current));
  }
}

/// Answers one handshake on [socket] the way WhatsApp's server does.
Future<_ServerSide> _serve(_FakeSocket socket, IdentityKeyPair root) async {
  final reader = FrameReader();
  var sawHeader = false;
  final frames = StreamIterator(
    socket.fromClient.stream.expand((message) {
      if (sawHeader) return reader.add(message);
      sawHeader = true;
      expect(message.sublist(0, 4), waConnectionHeader);
      return reader.add(message.sublist(4));
    }),
  );
  Future<Uint8List> next() async {
    expect(await frames.moveNext(), isTrue);
    return frames.current;
  }

  final hello = HandshakeMessage.fromBuffer(await next()).clientHello;
  expect(hello.hasPqMode(), isFalse, reason: 'classical XX only');
  final ephemeral = await _x25519.newKeyPair();
  final ephemeralPublic = (await ephemeral.extractPublicKey()).bytes;
  final static = await _x25519.newKeyPair();
  final staticPublic = (await static.extractPublicKey()).bytes;

  final chain = await signTestCertificateChain(
    root: root,
    leafKey: staticPublic,
    now: _now,
  );

  final handshake = await NoiseHandshake.start(waConnectionHeader);
  await handshake.authenticate(hello.ephemeral);
  await handshake.authenticate(ephemeralPublic);
  await handshake.mixIntoKey(await _agree(ephemeral, hello.ephemeral));
  final encryptedStatic = await handshake.encrypt(staticPublic);
  await handshake.mixIntoKey(await _agree(static, hello.ephemeral));
  final encryptedChain = await handshake.encrypt(chain);
  socket.toClient.add(
    FrameWriter(const []).frame(
      (HandshakeMessage()
            ..serverHello = (HandshakeMessage_ServerHello()
              ..ephemeral = ephemeralPublic
              ..static = encryptedStatic
              ..payload = encryptedChain))
          .writeToBuffer(),
    ),
  );

  final finish = HandshakeMessage.fromBuffer(await next()).clientFinish;
  final clientNoiseKey = await handshake.decrypt(
    Uint8List.fromList(finish.static),
    NoiseStage.serverStatic,
  );
  await handshake.mixIntoKey(await _agree(ephemeral, clientNoiseKey));
  final payload = ClientPayload.fromBuffer(
    await handshake.decrypt(
      Uint8List.fromList(finish.payload),
      NoiseStage.certificate,
    ),
  );
  return _ServerSide(
    clientNoiseKey,
    payload,
    await handshake.finishAsResponder(),
    socket,
    frames,
  );
}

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
  late UnpairedDeviceKeys keys;
  late _FakeSocket socket;

  setUp(() async {
    root = await IdentityKeyPair.generate();
    keys = await UnpairedDeviceKeys.generate();
    socket = _FakeSocket();
  });

  Future<(WhatsAppConnection, _ServerSide)> connect() async {
    final server = _serve(socket, root);
    final connection = await WhatsAppConnection.open(
      noiseKey: keys.noiseKey,
      payload: await keys.registrationPayload(),
      connect: (_) async => socket,
      clock: () => _now,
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
    final server = _serve(socket, await IdentityKeyPair.generate());
    unawaited(server.then((_) {}, onError: (Object _) {}));
    await expectLater(
      WhatsAppConnection.open(
        noiseKey: keys.noiseKey,
        payload: await keys.registrationPayload(),
        connect: (_) async => socket,
        clock: () => _now,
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
