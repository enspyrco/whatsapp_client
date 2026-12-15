/// The server half of a JID, the part after the `@`.
///
/// An open set: the known servers are named constants, and a server read off
/// the wire that is not among them is kept as it was sent.
final class JidServer {
  const JidServer._(this.wire);

  /// The server as written on the wire.
  final String wire;

  static const user = JidServer._('s.whatsapp.net');
  static const group = JidServer._('g.us');
  static const legacyUser = JidServer._('c.us');
  static const broadcast = JidServer._('broadcast');
  static const lid = JidServer._('lid');
  static const messenger = JidServer._('msgr');
  static const interop = JidServer._('interop');
  static const newsletter = JidServer._('newsletter');
  static const hosted = JidServer._('hosted');
  static const hostedLid = JidServer._('hosted.lid');
  static const bot = JidServer._('bot');

  static const _known = [
    user,
    group,
    legacyUser,
    broadcast,
    lid,
    messenger,
    interop,
    newsletter,
    hosted,
    hostedLid,
    bot,
  ];

  /// The server named [wire], or null when [wire] is empty.
  static JidServer? parse(String wire) {
    if (wire.isEmpty) return null;
    for (final known in _known) {
      if (known.wire == wire) return known;
    }
    return JidServer._(wire);
  }

  @override
  bool operator ==(Object other) => other is JidServer && other.wire == wire;

  @override
  int get hashCode => wire.hashCode;

  @override
  String toString() => wire;
}

/// The domain byte of a device JID, which also fixes its server.
enum JidDomain {
  whatsapp(0, JidServer.user),
  lid(1, JidServer.lid),
  hosted(128, JidServer.hosted),
  hostedLid(129, JidServer.hostedLid);

  const JidDomain(this.byte, this.server);

  final int byte;
  final JidServer server;

  /// The domain [byte] names, or null when it names none (and is an agent).
  static JidDomain? ofByte(int byte) {
    for (final domain in values) {
      if (domain.byte == byte) return domain;
    }
    return null;
  }
}

/// A WhatsApp address. Each kind is one of the four ways the binary codec
/// writes a JID, so the wire form is part of the value: decoding then
/// encoding gives back the same bytes.
sealed class Jid {
  const Jid();

  /// [text] as a JID: `user@server`, or `user:device@server` on a server
  /// whose users have devices. Null when it is neither. whatsmeow's
  /// ParseJID, without its `user.agent` form.
  static Jid? parse(String text) {
    final match = _text.firstMatch(text);
    if (match == null) return null;
    final user = match.group(1)!;
    final server = JidServer.parse(match.group(3)!);
    if (server == null) return null;
    final deviceText = match.group(2);
    if (deviceText == null) return UserAtServerJid(user, server);
    final device = int.parse(deviceText);
    for (final domain in JidDomain.values) {
      if (domain.server == server && device <= 0xff) {
        return DeviceJid(user, domain, device);
      }
    }
    return null;
  }

  static final _text = RegExp(r'^([^@:.]+)(?::(\d{1,5}))?@([^@]+)$');

  String get user;
  JidServer get server;
}

/// `user@server` with no device, written as a JID_PAIR. The user may be
/// empty, as in the bare server JID `@s.whatsapp.net`.
final class UserAtServerJid extends Jid {
  const UserAtServerJid(this.user, this.server);

  @override
  final String user;
  @override
  final JidServer server;

  @override
  bool operator ==(Object other) =>
      other is UserAtServerJid && other.user == user && other.server == server;

  @override
  int get hashCode => Object.hash(UserAtServerJid, user, server);

  @override
  String toString() => '$user@$server';
}

/// One device of a user, written as an AD_JID: a domain-or-agent byte, a
/// device byte, then the user. The server is not written; it follows from
/// the domain, so a device JID on any other server cannot be built.
final class DeviceJid extends Jid {
  const DeviceJid._(this.user, this.domainOrAgentByte, this.device);

  /// Device [device] (0 to 255) of [user] in [domain].
  factory DeviceJid(String user, JidDomain domain, int device) {
    RangeError.checkValueInInterval(device, 0, 255, 'device');
    return DeviceJid._(user, domain.byte, device);
  }

  /// A device on the WhatsApp server carrying a raw [agent] byte that names
  /// no domain.
  factory DeviceJid.withAgent(String user, int agent, int device) {
    RangeError.checkValueInInterval(agent, 0, 255, 'agent');
    RangeError.checkValueInInterval(device, 0, 255, 'device');
    if (JidDomain.ofByte(agent) != null) {
      throw ArgumentError.value(agent, 'agent', 'names a domain');
    }
    return DeviceJid._(user, agent, device);
  }

  /// Read back from the wire; any two bytes are valid.
  factory DeviceJid.fromWire(String user, int domainOrAgentByte, int device) =>
      DeviceJid._(user, domainOrAgentByte, device);

  @override
  final String user;

  /// The byte written first: a [JidDomain] byte, or else an agent byte on
  /// the WhatsApp server.
  final int domainOrAgentByte;
  final int device;

  /// The domain, or null when the first byte is an agent.
  JidDomain? get domain => JidDomain.ofByte(domainOrAgentByte);

  @override
  JidServer get server => domain?.server ?? JidServer.user;

  /// The JID to write when addressing this device. whatsmeow writes device
  /// 0 of a phone number or LID as plain `user@server` and every other
  /// device as an AD_JID, so this does the same.
  Jid get addressed => switch (domain) {
    JidDomain.whatsapp ||
    JidDomain.lid when device == 0 => UserAtServerJid(user, server),
    JidDomain.whatsapp ||
    JidDomain.lid ||
    JidDomain.hosted ||
    JidDomain.hostedLid ||
    null => this,
  };

  @override
  bool operator ==(Object other) =>
      other is DeviceJid &&
      other.user == user &&
      other.domainOrAgentByte == domainOrAgentByte &&
      other.device == device;

  @override
  int get hashCode => Object.hash(DeviceJid, user, domainOrAgentByte, device);

  @override
  String toString() => domain == null
      ? '${user}_$domainOrAgentByte:$device@$server'
      : '$user:$device@$server';
}

/// A Messenger device, written as an FB_JID: user, a 16-bit device, then the
/// server `msgr`.
final class MessengerDeviceJid extends Jid {
  const MessengerDeviceJid._(this.user, this.device);

  factory MessengerDeviceJid(String user, int device) {
    RangeError.checkValueInInterval(device, 0, 0xffff, 'device');
    return MessengerDeviceJid._(user, device);
  }

  @override
  final String user;
  final int device;

  @override
  JidServer get server => JidServer.messenger;

  @override
  bool operator ==(Object other) =>
      other is MessengerDeviceJid &&
      other.user == user &&
      other.device == device;

  @override
  int get hashCode => Object.hash(MessengerDeviceJid, user, device);

  @override
  String toString() => '$user:$device@$server';
}

/// A device on an interoperating network, written as an INTEROP_JID: user,
/// a 16-bit device, a 16-bit integrator, then the server `interop`.
final class InteropDeviceJid extends Jid {
  const InteropDeviceJid._(this.user, this.device, this.integrator);

  factory InteropDeviceJid(String user, int device, int integrator) {
    RangeError.checkValueInInterval(device, 0, 0xffff, 'device');
    RangeError.checkValueInInterval(integrator, 0, 0xffff, 'integrator');
    return InteropDeviceJid._(user, device, integrator);
  }

  @override
  final String user;
  final int device;
  final int integrator;

  @override
  JidServer get server => JidServer.interop;

  @override
  bool operator ==(Object other) =>
      other is InteropDeviceJid &&
      other.user == user &&
      other.device == device &&
      other.integrator == integrator;

  @override
  int get hashCode => Object.hash(InteropDeviceJid, user, device, integrator);

  @override
  String toString() => '$integrator-$user:$device@$server';
}
