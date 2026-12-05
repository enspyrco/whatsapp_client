// A fake WhatsApp server: it plays the responder side of the Noise XX
// handshake over an in-memory socket, with a certificate chain signed by a
// test root, then exchanges binary nodes with the client.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/noise/frames.dart';
import 'package:is_whatsapp_linked_device/src/noise/noise.dart';
import 'package:is_whatsapp_linked_device/src/proto/waWa6/WAWebProtobufsWa6.pb.dart';
import 'package:test/test.dart';

import 'test_certificate_chain.dart';

final _x25519 = X25519();

/// The clock both sides agree on; the test certificate chain is valid then.
final DateTime fakeServerNow = DateTime.utc(2026, 11, 23);

Future<Uint8List> _agree(SimpleKeyPair ours, List<int> theirs) async {
  final secret = await _x25519.sharedSecretKey(
    keyPair: ours,
    remotePublicKey: SimplePublicKey(theirs, type: KeyPairType.x25519),
  );
  return Uint8List.fromList(await secret.extractBytes());
}

/// The client's end of an in-memory websocket; the test holds the other.
final class FakeSocket implements MessageSocket {
  final StreamController<List<int>> toClient = StreamController();
  final StreamController<Uint8List> fromClient = StreamController();
  bool closed = false;

  /// When set, a [send] throws it instead of writing, once, after
  /// [sendsBeforeFailing] more sends have been written.
  Exception? failNextSend;
  int sendsBeforeFailing = 0;

  @override
  Stream<List<int>> get messages => toClient.stream;

  @override
  void send(Uint8List message) {
    if (closed) throw const SocketClosed();
    if (failNextSend case final failure?) {
      if (sendsBeforeFailing > 0) {
        sendsBeforeFailing--;
      } else {
        failNextSend = null;
        throw failure;
      }
    }
    fromClient.add(message);
  }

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
final class ServerSide {
  ServerSide._(
    this.clientNoiseKey,
    this.payload,
    this._transport,
    this.socket,
    this._frames,
  );

  final Uint8List clientNoiseKey;
  final ClientPayload payload;
  final FakeSocket socket;
  final NoiseTransport _transport;
  final StreamIterator<Uint8List> _frames;
  final FrameWriter _writer = FrameWriter(const []);

  Future<void> send(Node node) async =>
      sendRaw(await _transport.encrypt(encodeBinaryNode(node)));

  /// Sends [node] zlib-compressed (flags byte 2), as the server may.
  Future<void> sendCompressed(Node node) async {
    final body = encodeBinaryNode(node).sublist(1);
    await sendRaw(await _transport.encrypt([2, ...zlib.encode(body)]));
  }

  Future<void> sendRaw(List<int> frame) async =>
      socket.toClient.add(_writer.frame(frame));

  /// The next node the client sent, as its bytes on the wire.
  Future<Uint8List> receiveBytes() async {
    if (!await _frames.moveNext()) throw StateError('client went away');
    return _transport.decrypt(_frames.current);
  }

  Future<Node> receive() async => decodeBinaryNode(await receiveBytes());
}

/// Answers one handshake on [socket] the way WhatsApp's server does.
Future<ServerSide> serveHandshake(
  FakeSocket socket,
  IdentityKeyPair root,
) async {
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
    now: fakeServerNow,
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
  return ServerSide._(
    clientNoiseKey,
    payload,
    await handshake.finishAsResponder(),
    socket,
    frames,
  );
}

/// Opens client connections against fake servers, one per call, and hands
/// each server side to the test as it connects.
final class FakeWhatsApp {
  FakeWhatsApp(this.root);

  final IdentityKeyPair root;
  final StreamController<ServerSide> _servers = StreamController();
  late final StreamIterator<ServerSide> _next = StreamIterator(_servers.stream);

  /// The server side of the next connection the client opens.
  Future<ServerSide> nextServer() async {
    if (!await _next.moveNext()) throw StateError('no more connections');
    return _next.current;
  }

  Future<WhatsAppConnection> open(
    SimpleKeyPair noiseKey,
    ClientPayload payload,
  ) async {
    final socket = FakeSocket();
    final server = serveHandshake(socket, root);
    final connection = await WhatsAppConnection.open(
      noiseKey: noiseKey,
      payload: payload,
      connect: (_) async => socket,
      clock: () => fakeServerNow,
      certificateRoot: root.publicKey,
    );
    _servers.add(await server);
    return connection;
  }
}
