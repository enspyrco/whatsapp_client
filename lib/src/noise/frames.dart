import 'dart:typed_data';

/// The prologue sent once, before the first frame: 'W', 'A', the magic
/// value 6, and the binary token dictionary version 3.
final Uint8List waConnectionHeader = Uint8List.fromList([0x57, 0x41, 6, 3]);

/// A frame's payload length is 3 bytes, so a payload is below 2^24 bytes.
const int maxFramePayload = (1 << 24) - 1;

/// Turns payloads into wire frames: a 3-byte big-endian length then the
/// payload, with the connection [header] in front of the first one only.
final class FrameWriter {
  FrameWriter(List<int> header) : _header = Uint8List.fromList(header);

  Uint8List? _header;

  Uint8List frame(List<int> payload) {
    if (payload.length > maxFramePayload) {
      throw ArgumentError.value(
        payload.length,
        'payload.length',
        'exceeds $maxFramePayload',
      );
    }
    final header = _header ?? Uint8List(0);
    _header = null;
    final length = payload.length;
    return Uint8List.fromList([
      ...header,
      (length >> 16) & 0xff,
      (length >> 8) & 0xff,
      length & 0xff,
      ...payload,
    ]);
  }
}

/// Reassembles frames from websocket messages, which may hold several
/// frames, part of one, or split a length prefix.
final class FrameReader {
  final BytesBuilder _pending = BytesBuilder(copy: false);

  /// Adds one websocket message; returns every frame it completed.
  List<Uint8List> add(List<int> message) {
    _pending.add(message);
    final buffer = _pending.takeBytes();
    final frames = <Uint8List>[];
    var at = 0;
    while (buffer.length - at >= 3) {
      final length =
          (buffer[at] << 16) | (buffer[at + 1] << 8) | buffer[at + 2];
      if (buffer.length - at - 3 < length) break;
      frames.add(Uint8List.fromList(buffer.sublist(at + 3, at + 3 + length)));
      at += 3 + length;
    }
    _pending.add(Uint8List.sublistView(buffer, at));
    return frames;
  }
}
