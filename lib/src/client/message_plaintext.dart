// What a decrypted <enc> holds once the Signal layer is off: for version
// 2, a waE2E.Message followed by padding. Ported from whatsmeow 19d6135
// message.go (padMessage, unpadMessage).
import 'dart:math';
import 'dart:typed_data';

/// [plaintext] followed by n bytes that each hold n, with n from 1 to 15:
/// a number from 0 to 15 drawn from [random], where 0 becomes 15, as
/// whatsmeow draws it.
Uint8List padPlaintext(List<int> plaintext, Random random) {
  final drawn = random.nextInt(16);
  final padding = drawn == 0 ? 15 : drawn;
  return Uint8List.fromList([...plaintext, ...List.filled(padding, padding)]);
}

/// [plaintext] without its padding, or null when the padding is wrong.
///
/// Version 2 ends in n bytes that each hold n, where a last byte of 0 is
/// no padding, as whatsmeow reads it; version 3 has no padding.
Uint8List? unpadPlaintext(Uint8List plaintext, int version) {
  if (version == 3) return plaintext;
  if (plaintext.isEmpty) return null;
  final padding = plaintext.last;
  if (padding > plaintext.length) return null;
  final start = plaintext.length - padding;
  for (var i = start; i < plaintext.length; i++) {
    if (plaintext[i] != padding) return null;
  }
  return Uint8List.sublistView(plaintext, 0, start);
}
