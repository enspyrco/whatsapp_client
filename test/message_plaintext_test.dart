import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/src/session/message_plaintext.dart';
import 'package:test/test.dart';

void main() {
  // What whatsmeow 19d6135's unpadMessage(c, 2) returned for each input;
  // null where it returned an error.
  const whatsmeow = <(List<int>, List<int>?)>[
    ([], null),
    ([0], [0]),
    ([1, 2, 3, 1], [1, 2, 3]),
    ([9, 2, 2], [9]),
    ([9, 3, 3], null),
    ([3, 3, 3], []),
    ([4, 3, 3], null),
    ([5], null),
    ([1, 1], [1]),
  ];

  for (final (input, expected) in whatsmeow) {
    test('version 2 unpads $input as whatsmeow does', () {
      expect(unpadPlaintext(Uint8List.fromList(input), 2), expected);
    });
  }

  test('version 3 is not padded', () {
    expect(unpadPlaintext(Uint8List.fromList([7, 1]), 3), [7, 1]);
  });
}
