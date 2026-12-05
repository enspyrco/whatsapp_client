import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import '../binary/binary_node_codec.dart';
import '../binary/node.dart';
import '../noise/client_handshake.dart';
import '../noise/frames.dart';
import '../noise/noise.dart';
import '../proto/waWa6/WAWebProtobufsWa6.pb.dart';

/// WhatsApp's multi-device websocket.
final Uri whatsAppSocketUri = Uri.parse('wss://web.whatsapp.com/ws/chat');

/// How long the server has to answer the client hello, as in whatsmeow.
const Duration handshakeTimeout = Duration(seconds: 20);

/// A bidirectional stream of websocket binary messages.
abstract interface class MessageSocket {
  Stream<List<int>> get messages;

  /// Writes [message]. Throws [SocketClosed] once the socket is closing or
  /// closed, by either end.
  void send(Uint8List message);
  Future<void> close();

  /// The close code the peer sent, once [messages] is done.
  int? get closeCode;
}

/// Opens the real websocket to [uri] with WhatsApp Web's Origin header.
Future<MessageSocket> connectWebSocket(Uri uri) async => _IoMessageSocket(
  await WebSocket.connect(
    uri.toString(),
    headers: {'Origin': 'https://web.whatsapp.com'},
  ),
);

final class _IoMessageSocket implements MessageSocket {
  _IoMessageSocket(this._socket);

  final WebSocket _socket;
  bool _closing = false;

  @override
  Stream<List<int>> get messages => _socket
      .where((message) => message is List<int>)
      .map((message) => message as List<int>); // cast-ok: checked just above

  /// Checks first, since `add` on a closed sink throws a [StateError];
  /// nothing runs between the check and the write. `readyState` stays
  /// open after this end's own close, so that is tracked here.
  @override
  void send(Uint8List message) {
    if (_closing || _socket.readyState != WebSocket.open) {
      throw const SocketClosed();
    }
    _socket.add(message);
  }

  @override
  Future<void> close() {
    _closing = true;
    return _socket.close();
  }

  @override
  int? get closeCode => _socket.closeCode;
}

/// The socket is closing or closed, so a message was not written.
final class SocketClosed implements Exception {
  const SocketClosed();

  @override
  String toString() => 'socket closed';
}

/// The connection had ended, or ended in this send, so a node was not
/// sent. [cause] is what ended it here, when this send did.
final class ConnectionClosed implements Exception {
  const ConnectionClosed([this.cause]);

  final Exception? cause;

  @override
  String toString() =>
      cause == null ? 'connection closed' : 'connection closed: $cause';
}

/// Why a connection ended.
sealed class ConnectionEnd {
  const ConnectionEnd();
}

/// The server ended the stream with `<stream:error code=…>`. 440 means
/// another session replaced this one; 428 means the server closed it.
final class StreamErrorEnd extends ConnectionEnd {
  const StreamErrorEnd(this.code, this.node);

  /// The `code` attribute, when it has one.
  final int? code;
  final Node node;

  @override
  String toString() => 'stream:error code=$code';
}

/// The websocket closed without a stream error.
final class SocketClosedEnd extends ConnectionEnd {
  const SocketClosedEnd(this.closeCode);

  final int? closeCode;

  @override
  String toString() => 'socket closed (code $closeCode)';
}

/// A frame could not be decrypted or decoded; the stream cannot continue
/// past it, because the transport counters no longer line up.
final class UnreadableFrameEnd extends ConnectionEnd {
  const UnreadableFrameEnd(this.error);

  final Exception error;

  @override
  String toString() => 'unreadable frame: $error';
}

/// A frame could not be encrypted or written. Its Noise counter may
/// already have moved, so the frames after it would not line up.
final class SendFailedEnd extends ConnectionEnd {
  const SendFailedEnd(this.error);

  final Exception error;

  @override
  String toString() => 'send failed: $error';
}

/// An encrypted, framed connection to WhatsApp after the Noise handshake:
/// binary nodes in and out.
final class WhatsAppConnection {
  WhatsAppConnection._(this._socket, this._writer, this._transport);

  final MessageSocket _socket;
  final FrameWriter _writer;
  final NoiseTransport _transport;
  final StreamController<Node> _nodes = StreamController<Node>();
  final Completer<ConnectionEnd> _ended = Completer<ConnectionEnd>();
  Future<void> _sending = Future<void>.value();
  int _framesWritten = 0;

  /// Every node the server sends, in order.
  Stream<Node> get nodes => _nodes.stream;

  /// Completes once, with why the connection ended.
  Future<ConnectionEnd> get ended => _ended.future;

  /// Connects, runs the handshake with [payload], and starts reading.
  static Future<WhatsAppConnection> open({
    required SimpleKeyPair noiseKey,
    required ClientPayload payload,
    Future<MessageSocket> Function(Uri uri) connect = connectWebSocket,
    DateTime Function() clock = DateTime.now,
    Uri? uri,
    Uint8List? certificateRoot,
  }) async {
    final socket = await connect(uri ?? whatsAppSocketUri);
    final writer = FrameWriter(waConnectionHeader);
    final reader = FrameReader();
    final incoming = StreamIterator(socket.messages.expand(reader.add));
    Future<Uint8List> receiveFrame() async {
      if (!await incoming.moveNext().timeout(handshakeTimeout)) {
        throw SocketException(
          'closed during the handshake (code ${socket.closeCode})',
        );
      }
      return incoming.current;
    }

    final NoiseTransport transport;
    try {
      transport = await runClientHandshake(
        sendFrame: (payload) => socket.send(writer.frame(payload)),
        receiveFrame: receiveFrame,
        noiseKey: noiseKey,
        payload: payload,
        clock: clock,
        certificateRoot: certificateRoot,
      );
    } on Exception {
      await incoming.cancel();
      await socket.close();
      rethrow;
    }
    final connection = WhatsAppConnection._(socket, writer, transport);
    unawaited(connection._read(incoming));
    return connection;
  }

  Future<void> _read(StreamIterator<Uint8List> incoming) async {
    try {
      while (await incoming.moveNext()) {
        final node = decodeBinaryNode(
          await _transport.decrypt(incoming.current),
        );
        // wire-ok: a tag the server ends the stream with, read where it arrives
        if (node.tag == 'stream:error') {
          final code = node.attributes['code'];
          _finish(StreamErrorEnd(int.tryParse('$code'), node));
          return;
        }
        _nodes.add(node);
      }
      _finish(SocketClosedEnd(_socket.closeCode));
    } on NoiseDecryptException catch (error) {
      _finish(UnreadableFrameEnd(error));
    } on BinaryNodeFormatException catch (error) {
      _finish(UnreadableFrameEnd(error));
    } finally {
      await incoming.cancel();
    }
  }

  void _finish(ConnectionEnd end) {
    if (_ended.isCompleted) return;
    _ended.complete(end);
    unawaited(_nodes.close());
    unawaited(_socket.close());
  }

  /// Encodes, encrypts and writes [node] once every earlier send has been
  /// written, and returns its frame number on this connection, from 1.
  /// The Noise nonce is taken as an encryption starts, so sends run one at
  /// a time to reach the socket in nonce order; frame number, nonce and
  /// socket order are then one order.
  ///
  /// Throws [ConnectionClosed] when the connection has ended, or when
  /// encrypting or writing fails, which ends it. Any [Node] encodes, since
  /// its constructor holds the limits the encoding has.
  Future<int> send(Node node) {
    final plaintext = encodeBinaryNode(node);
    final written = _sending.then((_) => _write(plaintext));
    _sending = written.then<void>((_) {}, onError: (Object _) {});
    return written;
  }

  Future<int> _write(Uint8List plaintext) async {
    if (_ended.isCompleted) throw const ConnectionClosed();
    try {
      final ciphertext = await _transport.encrypt(plaintext);
      if (_ended.isCompleted) throw const ConnectionClosed();
      _socket.send(_writer.frame(ciphertext));
    } on ConnectionClosed {
      rethrow;
    } on Exception catch (error) {
      _finish(SendFailedEnd(error));
      throw ConnectionClosed(error);
    }
    return ++_framesWritten;
  }

  /// Closes the socket; [ended] completes with [SocketClosedEnd].
  Future<void> close() async => _finish(const SocketClosedEnd(null));
}
