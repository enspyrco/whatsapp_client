// Key material in JSON: bytes as base64, checked for length on the way in.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';

extension JsonBytes on JsonObject {
  /// The base64 field [key], which must decode to [length] bytes.
  Uint8List bytes(String key, int length) {
    final Uint8List decoded;
    try {
      decoded = base64.decode(string(key));
    } on FormatException {
      throw JsonFieldException(key, 'base64');
    }
    if (decoded.length != length) {
      throw JsonFieldException(key, '$length bytes of base64');
    }
    return decoded;
  }
}
