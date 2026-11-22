/// The bytes of the binary XML format that are not tokens. Bytes 1 to 235
/// are single-byte tokens; 240 to 244 are unassigned.
enum WireTag {
  listEmpty(0),
  dictionary0(236),
  dictionary1(237),
  dictionary2(238),
  dictionary3(239),
  interopJid(245),
  fbJid(246),
  adJid(247),
  list8(248),
  list16(249),
  jidPair(250),
  hex8(251),
  binary8(252),
  binary20(253),
  binary32(254),
  nibble8(255);

  const WireTag(this.byte);

  final int byte;

  static final List<WireTag?> _byByte = () {
    final table = List<WireTag?>.filled(256, null);
    for (final tag in values) {
      table[tag.byte] = tag;
    }
    return table;
  }();

  /// The tag [byte] is, or null when it is a token or unassigned.
  static WireTag? ofByte(int byte) => _byByte[byte];
}

/// The longest string NIBBLE_8 or HEX_8 can pack.
const packedMax = 127;
