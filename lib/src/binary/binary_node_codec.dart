import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'jid.dart';
import 'node.dart';
import 'token_tables.dart';
import 'wire_tag.dart';

/// [node] as WhatsApp's binary XML, after a flags byte of 0 (uncompressed).
Uint8List encodeBinaryNode(Node node) {
  final out = BytesBuilder(copy: false)..addByte(0);
  _NodeEncoder(out).writeNode(node);
  return out.takeBytes();
}

/// The deepest a decoded node may nest, counting the root as 1. Real stanzas
/// nest under ten deep; the limit keeps a hostile frame off the call stack.
const maxNodeDepth = 256;

/// The node in [frame]: a flags byte (`flags & 2` means zlib), then one
/// node and nothing after it.
///
/// Throws a [BinaryNodeFormatException] when [frame] is not one node.
Node decodeBinaryNode(Uint8List frame) {
  if (frame.isEmpty) throw const BinaryNodeFormatException('empty frame', 0);
  final Uint8List body;
  if (frame[0] & 2 != 0) {
    try {
      body = Uint8List.fromList(zlib.decode(Uint8List.sublistView(frame, 1)));
    } on FormatException catch (e) {
      throw BinaryNodeFormatException('bad zlib body: ${e.message}', 1);
    }
  } else {
    body = Uint8List.sublistView(frame, 1);
  }
  final decoder = _NodeDecoder(body);
  final node = decoder.readNode();
  if (decoder.offset != body.length) {
    throw BinaryNodeFormatException(
      '${body.length - decoder.offset} bytes after the node',
      decoder.offset,
    );
  }
  return node;
}

/// Bytes that are not one well-formed binary node.
final class BinaryNodeFormatException implements Exception {
  const BinaryNodeFormatException(this.message, this.offset);

  final String message;

  /// Where in the (decompressed) node bytes the problem was found.
  final int offset;

  @override
  String toString() => 'BinaryNodeFormatException at $offset: $message';
}

/// Where a token sits: a single-byte index, or a dictionary and an index.
typedef _TokenPlace = ({int? dictionary, int index});

final Map<String, _TokenPlace> _tokenPlaces = () {
  final places = <String, _TokenPlace>{};
  for (var i = 1; i < singleByteTokens.length; i++) {
    places[singleByteTokens[i]] = (dictionary: null, index: i);
  }
  for (var d = 0; d < doubleByteTokens.length; d++) {
    for (var i = 0; i < doubleByteTokens[d].length; i++) {
      places[doubleByteTokens[d][i]] = (dictionary: d, index: i);
    }
  }
  return places;
}();

final class _NodeEncoder {
  _NodeEncoder(this._out);

  final BytesBuilder _out;

  void writeNode(Node node) {
    final content = node.content;
    _writeListStart(2 * node.attributes.length + 1 + (content == null ? 0 : 1));
    _writeText(node.tag);
    for (final MapEntry(:key, :value) in node.attributes.entries) {
      _writeText(key);
      _writeValue(value);
    }
    switch (content) {
      case null:
        break;
      case BytesContent(:final bytes):
        _writeByteLength(bytes.length);
        _out.add(bytes);
      case ChildrenContent(:final children):
        _writeListStart(children.length);
        children.forEach(writeNode);
      case ValueContent(:final value):
        _writeValue(value);
    }
  }

  void _writeValue(NodeValue value) => switch (value) {
    TextValue(:final text) => _writeText(text),
    JidValue(:final jid) => _writeJid(jid),
  };

  void _writeText(String text) {
    if (text.isEmpty) {
      _writeByteLength(0);
      return;
    }
    final place = _tokenPlaces[text];
    if (place != null) {
      if (place.dictionary case final d?) {
        _out.addByte(WireTag.dictionary0.byte + d);
      }
      _out.addByte(place.index);
    } else if (_packs(text, _nibbleValue)) {
      _writePacked(text, WireTag.nibble8, _nibbleValue);
    } else if (_packs(text, _hexValue)) {
      _writePacked(text, WireTag.hex8, _hexValue);
    } else {
      final bytes = utf8.encode(text);
      _writeByteLength(bytes.length);
      _out.add(bytes);
    }
  }

  void _writeJid(Jid jid) {
    switch (jid) {
      case UserAtServerJid(:final user, :final server):
        _out.addByte(WireTag.jidPair.byte);
        if (user.isEmpty) {
          _out.addByte(WireTag.listEmpty.byte);
        } else {
          _writeText(user);
        }
        _writeText(server.wire);
      case DeviceJid(:final user, :final domainOrAgentByte, :final device):
        _out
          ..addByte(WireTag.adJid.byte)
          ..addByte(domainOrAgentByte)
          ..addByte(device);
        _writeText(user);
      case MessengerDeviceJid(:final user, :final device, :final server):
        _out.addByte(WireTag.fbJid.byte);
        _writeText(user);
        _writeUint16(device);
        _writeText(server.wire);
      case InteropDeviceJid(
        :final user,
        :final device,
        :final integrator,
        :final server,
      ):
        _out.addByte(WireTag.interopJid.byte);
        _writeText(user);
        _writeUint16(device);
        _writeUint16(integrator);
        _writeText(server.wire);
    }
  }

  void _writeListStart(int size) {
    if (size == 0) {
      _out.addByte(WireTag.listEmpty.byte);
    } else if (size < 256) {
      _out
        ..addByte(WireTag.list8.byte)
        ..addByte(size);
    } else {
      _out.addByte(WireTag.list16.byte);
      _writeUint16(size);
    }
  }

  void _writeByteLength(int length) {
    if (length < 256) {
      _out
        ..addByte(WireTag.binary8.byte)
        ..addByte(length);
    } else if (length < 1 << 20) {
      _out
        ..addByte(WireTag.binary20.byte)
        ..addByte((length >> 16) & 0x0f)
        ..addByte((length >> 8) & 0xff)
        ..addByte(length & 0xff);
    } else if (length < 1 << 32) {
      _out
        ..addByte(WireTag.binary32.byte)
        ..addByte((length >> 24) & 0xff)
        ..addByte((length >> 16) & 0xff)
        ..addByte((length >> 8) & 0xff)
        ..addByte(length & 0xff);
    } else {
      throw ArgumentError.value(length, 'length', 'over 32 bits');
    }
  }

  void _writeUint16(int value) => _out
    ..addByte((value >> 8) & 0xff)
    ..addByte(value & 0xff);

  void _writePacked(String text, WireTag tag, int? Function(int) valueOf) {
    final pairs = text.length ~/ 2;
    final odd = text.length.isOdd;
    _out
      ..addByte(tag.byte)
      ..addByte((pairs + (odd ? 1 : 0)) | (odd ? 0x80 : 0));
    for (var i = 0; i < pairs; i++) {
      final high = valueOf(text.codeUnitAt(2 * i))!;
      final low = valueOf(text.codeUnitAt(2 * i + 1))!;
      _out.addByte(high << 4 | low);
    }
    if (odd) _out.addByte(valueOf(text.codeUnitAt(text.length - 1))! << 4 | 15);
  }
}

/// Whether every character of [text] has a packed value, and it is short
/// enough to pack.
bool _packs(String text, int? Function(int) valueOf) {
  if (text.length > packedMax) return false;
  for (final unit in text.codeUnits) {
    if (valueOf(unit) == null) return false;
  }
  return true;
}

const _zero = 0x30, _nine = 0x39, _upperA = 0x41, _upperF = 0x46;
const _dash = 0x2d, _dot = 0x2e, _colon = 0x3a;

int? _nibbleValue(int unit) => switch (unit) {
  >= _zero && <= _nine => unit - _zero,
  _dash => 10,
  _dot => 11,
  _ => null,
};

int? _hexValue(int unit) => switch (unit) {
  >= _zero && <= _nine => unit - _zero,
  >= _upperA && <= _upperF => unit - _upperA + 10,
  _ => null,
};

final class _NodeDecoder {
  _NodeDecoder(this._bytes);

  final Uint8List _bytes;
  int offset = 0;

  Never _fail(String message) =>
      throw BinaryNodeFormatException(message, offset);

  int _readByte() {
    if (offset >= _bytes.length) _fail('end of input');
    return _bytes[offset++];
  }

  int _readUint(int n) {
    if (offset + n > _bytes.length) _fail('end of input');
    var value = 0;
    for (var i = 0; i < n; i++) {
      value = value << 8 | _bytes[offset++];
    }
    return value;
  }

  int _readUint20() => _readUint(3) & 0xfffff;

  Uint8List _readBytes(int length) {
    if (offset + length > _bytes.length) _fail('end of input');
    final bytes = Uint8List.sublistView(_bytes, offset, offset + length);
    offset += length;
    return Uint8List.fromList(bytes);
  }

  int _readListSize(int byte) => switch (WireTag.ofByte(byte)) {
    WireTag.listEmpty => 0,
    WireTag.list8 => _readByte(),
    WireTag.list16 => _readUint(2),
    null ||
    WireTag.dictionary0 ||
    WireTag.dictionary1 ||
    WireTag.dictionary2 ||
    WireTag.dictionary3 ||
    WireTag.interopJid ||
    WireTag.fbJid ||
    WireTag.adJid ||
    WireTag.jidPair ||
    WireTag.hex8 ||
    WireTag.binary8 ||
    WireTag.binary20 ||
    WireTag.binary32 ||
    WireTag.nibble8 => _fail('byte $byte does not start a list'),
  };

  Node readNode([int depth = 1]) {
    if (depth > maxNodeDepth) _fail('a node deeper than $maxNodeDepth');
    final size = _readListSize(_readByte());
    if (size == 0) _fail('a node list of length zero');
    final tag = _readText(_readByte(), 'the tag');
    if (tag.isEmpty) _fail('an empty tag');
    final attributes = <String, NodeValue>{};
    for (var i = 0; i < (size - 1) >> 1; i++) {
      final key = _readText(_readByte(), 'an attribute name');
      attributes[key] = _readValue(_readByte());
    }
    if (size.isOdd) return Node(tag, attributes: attributes);
    return Node(tag, attributes: attributes, content: _readContent(depth));
  }

  NodeContent _readContent(int depth) {
    final byte = _readByte();
    return switch (WireTag.ofByte(byte)) {
      WireTag.listEmpty || WireTag.list8 || WireTag.list16 => ChildrenContent([
        for (var i = _readListSize(byte); i > 0; i--) readNode(depth + 1),
      ]),
      WireTag.binary8 => BytesContent(_readBytes(_readByte())),
      WireTag.binary20 => BytesContent(_readBytes(_readUint20())),
      WireTag.binary32 => BytesContent(_readBytes(_readUint(4))),
      null ||
      WireTag.dictionary0 ||
      WireTag.dictionary1 ||
      WireTag.dictionary2 ||
      WireTag.dictionary3 ||
      WireTag.interopJid ||
      WireTag.fbJid ||
      WireTag.adJid ||
      WireTag.jidPair ||
      WireTag.hex8 ||
      WireTag.nibble8 => ValueContent(_readValue(byte)),
    };
  }

  NodeValue _readValue(int byte) => switch (WireTag.ofByte(byte)) {
    WireTag.jidPair => JidValue(_readJidPair()),
    WireTag.adJid => JidValue(_readDeviceJid()),
    WireTag.fbJid => JidValue(_readMessengerJid()),
    WireTag.interopJid => JidValue(_readInteropJid()),
    null ||
    WireTag.listEmpty ||
    WireTag.dictionary0 ||
    WireTag.dictionary1 ||
    WireTag.dictionary2 ||
    WireTag.dictionary3 ||
    WireTag.list8 ||
    WireTag.list16 ||
    WireTag.hex8 ||
    WireTag.binary8 ||
    WireTag.binary20 ||
    WireTag.binary32 ||
    WireTag.nibble8 => TextValue(_readText(byte, 'a value')),
  };

  // Refuses a JID by its tag byte, before reading it: a JID's parts are read
  // here, so reading first would let JIDs nest one byte per level.
  String _readText(int byte, String what) {
    final tag = WireTag.ofByte(byte);
    if (tag == null) {
      if (byte < singleByteTokens.length) return singleByteTokens[byte];
      _fail('unassigned byte $byte');
    }
    return switch (tag) {
      WireTag.listEmpty => '',
      WireTag.dictionary0 ||
      WireTag.dictionary1 ||
      WireTag.dictionary2 ||
      WireTag.dictionary3 =>
        doubleByteTokens[byte - WireTag.dictionary0.byte][_readByte()],
      WireTag.binary8 => _readUtf8(_readByte()),
      WireTag.binary20 => _readUtf8(_readUint20()),
      WireTag.binary32 => _readUtf8(_readUint(4)),
      WireTag.nibble8 => _readPacked(_nibbleChar),
      WireTag.hex8 => _readPacked(_hexChar),
      WireTag.jidPair ||
      WireTag.adJid ||
      WireTag.fbJid ||
      WireTag.interopJid => _fail('$what is a JID'),
      WireTag.list8 || WireTag.list16 => _fail('a list where a value belongs'),
    };
  }

  // Malformed UTF-8 decodes to U+FFFD, as the reference client does.
  String _readUtf8(int length) =>
      utf8.decode(_readBytes(length), allowMalformed: true);

  String _readPacked(int? Function(int) charOf) {
    final start = _readByte();
    final units = <int>[];
    for (var i = 0; i < (start & 0x7f); i++) {
      final byte = _readByte();
      for (final value in [byte >> 4, byte & 0x0f]) {
        units.add(charOf(value) ?? _fail('packed value $value'));
      }
    }
    if (start & 0x80 != 0 && units.isNotEmpty) units.removeLast();
    return String.fromCharCodes(units);
  }

  UserAtServerJid _readJidPair() {
    final user = _readText(_readByte(), 'a JID user');
    final server = JidServer.parse(_readText(_readByte(), 'a JID server'));
    if (server == null) _fail('a JID with an empty server');
    return UserAtServerJid(user, server);
  }

  DeviceJid _readDeviceJid() {
    final domainOrAgent = _readByte();
    final device = _readByte();
    final user = _readText(_readByte(), 'a JID user');
    return DeviceJid.fromWire(user, domainOrAgent, device);
  }

  MessengerDeviceJid _readMessengerJid() {
    final user = _readText(_readByte(), 'a JID user');
    final device = _readUint(2);
    _expectServer(JidServer.messenger);
    return MessengerDeviceJid(user, device);
  }

  InteropDeviceJid _readInteropJid() {
    final user = _readText(_readByte(), 'a JID user');
    final device = _readUint(2);
    final integrator = _readUint(2);
    _expectServer(JidServer.interop);
    return InteropDeviceJid(user, device, integrator);
  }

  void _expectServer(JidServer expected) {
    final server = _readText(_readByte(), 'a JID server');
    if (server != expected.wire) _fail('server $server, not $expected');
  }
}

// A padding nibble (15) decodes to NUL in both packings, as in the
// reference clients; the odd-length flag then drops it. 12 is ':', which
// only the server packs, so it is read here and never written.
int? _nibbleChar(int value) => switch (value) {
  <= 9 => _zero + value,
  10 => _dash,
  11 => _dot,
  12 => _colon,
  15 => 0,
  _ => null,
};

int? _hexChar(int value) => value <= 9 ? _zero + value : _upperA + value - 10;
