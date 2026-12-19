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
import 'read_error_recording_socket.dart';

/// WhatsApp's multi-device websocket.
final Uri whatsAppSocketUri = Uri.parse('wss://web.whatsapp.com/ws/chat');

/// How long the server has to answer the client hello, as in whatsmeow.
const Duration handshakeTimeout = Duration(seconds: 20);

/// A bidirectional stream of websocket binary messages.
abstract interface class MessageSocket {
  /// Each message, ending with an [IOException] when reading the socket
  /// failed.
  Stream<List<int>> get messages;

  /// Writes [message]. Throws [SocketClosed] once the socket is closing or
  /// closed, by either end.
  void send(Uint8List message);
  Future<void> close();

  /// How the socket closed, once [messages] is done: the code the peer sent,
  /// 1005 for a close without one, 1006 when the peer went away without a
  /// close, or Dart's own 1002 for a frame that breaks the protocol.
  int? get closeCode;
}

/// Opens the real websocket to [uri] with WhatsApp Web's Origin header.
Future<MessageSocket> connectWebSocket(Uri uri) async {
  ReadErrorRecordingSocket? recording;
  final client = HttpClient()
    ..connectionFactory = (url, proxyHost, proxyPort) async {
      // Dart sets up TLS over a proxy's socket itself, and only on a socket
      // of its own, so read errors through a proxy stay unrecorded.
      if (proxyHost != null && proxyPort != null) {
        return Socket.startConnect(proxyHost, proxyPort);
      }
      // A wss address that names no port arrives here as port 0.
      final connecting = url.isScheme('https')
          ? await SecureSocket.startConnect(
              url.host,
              url.port == 0 ? HttpClient.defaultHttpsPort : url.port,
            )
          : await Socket.startConnect(
              url.host,
              url.port == 0 ? HttpClient.defaultHttpPort : url.port,
            );
      return ConnectionTask.fromSocket(
        connecting.socket.then(
          (socket) => recording = ReadErrorRecordingSocket(socket),
        ),
        connecting.cancel,
      );
    };
  try {
    final socket = await WebSocket.connect(
      uri.toString(),
      headers: {'Origin': 'https://web.whatsapp.com'},
      customClient: client,
    );
    return _IoMessageSocket(socket, () => recording?.readError);
  } finally {
    client.close();
  }
}

final class _IoMessageSocket implements MessageSocket {
  _IoMessageSocket(this._socket, this._readError);

  final WebSocket _socket;
  final IOException? Function() _readError;
  bool _closing = false;

  @override
  Stream<List<int>> get messages => _socket.transform(
    StreamTransformer.fromHandlers(
      handleData: (message, sink) {
        if (message is List<int>) sink.add(message);
      },
      handleDone: (sink) {
        if (_readError() case final error?) sink.addError(error);
        sink.close();
      },
    ),
  );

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
  String toString() => switch (cause) {
    null => 'connection closed',
    final cause => 'connection closed: ${withoutPort(cause)}',
  };
}

/// [error] as text, leaving out the address and port of a
/// [SocketException]: the port dart:io gives is this end's own, which reads
/// as if it were the server's.
String withoutPort(Exception error) => switch (error) {
  SocketException(:final message, osError: final cause?)
      when cause.message != message =>
    '$message: ${cause.message} (errno ${cause.errorCode})',
  SocketException(:final message, osError: final cause?) =>
    '$message (errno ${cause.errorCode})',
  SocketException(:final message) => message,
  _ => '$error',
};

/// Why a connection ended.
sealed class ConnectionEnd {
  const ConnectionEnd();
}

/// The server ended the stream because another connection logged in with
/// this device's keys: `<stream:error>` with `<conflict type="replaced">`
/// (code 440). Reconnecting would only push that one off in turn.
final class StreamReplacedEnd extends ConnectionEnd {
  const StreamReplacedEnd(this.node);

  final Node node;

  @override
  String toString() =>
      'replaced: another connection logged in with this device\'s keys '
      '(stream:error conflict replaced). It may be on another machine, '
      'anywhere a copy of the credentials is.';
}

/// The phone unlinked this device: `<stream:error code="401">` with
/// `<conflict type="device_removed">`. Its credentials no longer log in.
final class DeviceRemovedEnd extends ConnectionEnd {
  const DeviceRemovedEnd(this.node);

  final Node node;

  @override
  String toString() =>
      'device removed: the phone unlinked this device '
      '(stream:error 401 device_removed); link it again';
}

/// The server ended the stream with any other `<stream:error code=…>`:
/// 515 asks for a reconnect after pairing, 503 is the server restarting.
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

  /// [MessageSocket.closeCode], or null when this end closed it.
  final int? closeCode;

  @override
  String toString() => 'socket closed (code $closeCode)';
}

/// Reading the socket failed: the network dropped the connection, or the
/// other end reset it.
final class SocketFailedEnd extends ConnectionEnd {
  const SocketFailedEnd(this.error);

  final IOException error;

  @override
  String toString() => 'socket failed: ${withoutPort(error)}';
}

/// The server answered no keep-alive ping for too long, so this end closed
/// the socket: the network can drop a connection without either end being
/// told.
final class PingsUnansweredEnd extends ConnectionEnd {
  const PingsUnansweredEnd();

  @override
  String toString() => 'no answer to keep-alive pings';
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
  String toString() => 'send failed: ${withoutPort(error)}';
}

/// Why the server ended the stream with [node], as whatsmeow reads it: a
/// replaced conflict by its type whatever the code, a removed device by
/// 401 and its type, and anything else by its code.
ConnectionEnd streamErrorEndOf(Node node) {
  final code = int.tryParse('${node.attributes['code']}');
  final conflict = switch (node.child('conflict')?.attributes['type']) {
    TextValue(:final text) => text,
    JidValue() || null => null,
  };
  // wire-ok: the conflict type the server writes, read where it arrives
  return switch ((code, conflict)) {
    (_, 'replaced') => StreamReplacedEnd(node),
    (401, 'device_removed') => DeviceRemovedEnd(node),
    _ => StreamErrorEnd(code, node),
  };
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

  /// Every node the server sends, in order.
  Stream<Node> get nodes => _nodes.stream;

  /// Completes once, with why the connection ended.
  Future<ConnectionEnd> get ended => _ended.future;

  /// Whether [ended] has completed.
  bool get hasEnded => _ended.isCompleted;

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
          _finish(streamErrorEndOf(node));
          return;
        }
        _nodes.add(node);
      }
      _finish(SocketClosedEnd(_socket.closeCode));
    } on IOException catch (error) {
      _finish(SocketFailedEnd(error));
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
  /// written. The Noise nonce is taken as an encryption starts, so sends
  /// run one at a time to reach the socket in nonce order.
  ///
  /// Throws [ConnectionClosed] when the connection has ended, or when
  /// encrypting or writing fails, which ends it. Any [Node] encodes, since
  /// its constructor holds the limits the encoding has.
  Future<void> send(Node node) {
    final plaintext = encodeBinaryNode(node);
    final written = _sending.then((_) => _write(plaintext));
    _sending = written.then<void>((_) {}, onError: (Object _) {});
    return written;
  }

  Future<void> _write(Uint8List plaintext) async {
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
  }

  /// Closes the socket; [ended] completes with [end], unless the connection
  /// had already ended.
  Future<void> close([ConnectionEnd end = const SocketClosedEnd(null)]) async =>
      _finish(end);
}
