// What a decrypted <enc> holds once the Signal layer is off: for version
// 2, a waE2E.Message followed by padding. Ported from whatsmeow 19d6135
// message.go (unpadMessage).
import 'dart:typed_data';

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
