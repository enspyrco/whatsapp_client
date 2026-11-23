import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/src/noise/frames.dart';
import 'package:test/test.dart';

void main() {
  test('the header goes in front of the first frame only', () {
    final writer = FrameWriter(waConnectionHeader);
    expect(writer.frame([9, 8]), [0x57, 0x41, 6, 3, 0, 0, 2, 9, 8]);
    expect(writer.frame([7]), [0, 0, 1, 7]);
  });

  test('the length is 3 bytes, big-endian', () {
    final frame = FrameWriter(const []).frame(Uint8List(0x010203));
    expect(frame.sublist(0, 3), [1, 2, 3]);
  });

  test('a payload of 2^24 bytes cannot be framed', () {
    expect(
      () => FrameWriter(const []).frame(Uint8List(1 << 24)),
      throwsArgumentError,
    );
  });

  group('FrameReader', () {
    final wire = [
      0, 0, 2, 1, 2, //
      0, 0, 0, //
      0, 0, 3, 4, 5, 6,
    ];
    const frames = [
      [1, 2],
      <int>[],
      [4, 5, 6],
    ];

    test('reads several frames from one message', () {
      expect(FrameReader().add(wire), frames);
    });

    test('reads frames delivered one byte at a time', () {
      final reader = FrameReader();
      final read = [
        for (final byte in wire) ...reader.add([byte]),
      ];
      expect(read, frames);
    });

    test('reads every split of the wire into two messages', () {
      for (var split = 0; split <= wire.length; split++) {
        final reader = FrameReader();
        final read = [
          ...reader.add(wire.sublist(0, split)),
          ...reader.add(wire.sublist(split)),
        ];
        expect(read, frames, reason: 'split at $split');
      }
    });
  });
}
