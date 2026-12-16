import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// A [Socket] that remembers the first error reading it gave, and passes
/// everything on unchanged.
///
/// Dart's [WebSocket] drops a read error and reports close code 1002 in its
/// place, so the error has to be noted on the way in.
final class ReadErrorRecordingSocket extends StreamView<Uint8List>
    implements Socket {
  factory ReadErrorRecordingSocket(Socket socket) {
    final recorded = _FirstReadError();
    return ReadErrorRecordingSocket._(socket, recorded);
  }

  ReadErrorRecordingSocket._(this._socket, this._recorded)
    : super(
        _socket.transform(
          StreamTransformer.fromHandlers(
            handleError: (error, stack, sink) {
              if (error is IOException) _recorded.error ??= error;
              sink.addError(error, stack);
            },
          ),
        ),
      );

  final Socket _socket;
  final _FirstReadError _recorded;

  /// The first error reading gave: a reset, a timeout, a TLS failure.
  IOException? get readError => _recorded.error;

  @override
  Encoding get encoding => _socket.encoding;

  @override
  set encoding(Encoding value) => _socket.encoding = value;

  @override
  void add(List<int> data) => _socket.add(data);

  @override
  void write(Object? object) => _socket.write(object);

  @override
  void writeAll(Iterable<Object?> objects, [String separator = '']) =>
      _socket.writeAll(objects, separator);

  @override
  void writeln([Object? object = '']) => _socket.writeln(object);

  @override
  void writeCharCode(int charCode) => _socket.writeCharCode(charCode);

  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      _socket.addError(error, stackTrace);

  @override
  Future<void> addStream(Stream<List<int>> stream) => _socket.addStream(stream);

  @override
  Future<void> flush() => _socket.flush();

  @override
  Future<void> close() => _socket.close();

  @override
  Future<void> get done => _socket.done;

  @override
  void destroy() => _socket.destroy();

  @override
  bool setOption(SocketOption option, bool enabled) =>
      _socket.setOption(option, enabled);

  @override
  Uint8List getRawOption(RawSocketOption option) =>
      _socket.getRawOption(option);

  @override
  void setRawOption(RawSocketOption option) => _socket.setRawOption(option);

  @override
  InternetAddress get address => _socket.address;

  @override
  int get port => _socket.port;

  @override
  InternetAddress get remoteAddress => _socket.remoteAddress;

  @override
  int get remotePort => _socket.remotePort;
}

final class _FirstReadError {
  IOException? error;
}
