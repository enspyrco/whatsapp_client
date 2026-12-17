// Key material in JSON: bytes as base64, checked for length on the way in.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';

extension JsonBytes on JsonValue {
  /// This value as base64 that decodes to [length] bytes: 16, 32 or 64.
  Uint8List asBytes(int length) {
    final text = asString();
    final Uint8List decoded;
    try {
      decoded = base64.decode(text);
    } on FormatException {
      throw JsonFieldException.at(path, const WantedPhrase('base64'));
    }
    if (decoded.length != length) {
      throw JsonFieldException.at(path, _bytesOfBase64(length));
    }
    return decoded;
  }
}

WantedPhrase _bytesOfBase64(int length) => switch (length) {
  16 => const WantedPhrase('16 bytes of base64'),
  32 => const WantedPhrase('32 bytes of base64'),
  64 => const WantedPhrase('64 bytes of base64'),
  _ => throw ArgumentError.value(length, 'length', 'is not 16, 32 or 64'),
};
