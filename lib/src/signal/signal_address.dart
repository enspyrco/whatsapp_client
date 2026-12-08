// Which device a Signal session is with: libsignal's ProtocolAddress, a
// name and a device number, worked out from a JID as whatsmeow 19d6135's
// types/jid.go SignalAddress does.
import '../binary/jid.dart';

final class SignalAddress {
  const SignalAddress._(this.name, this.device);

  /// The user, followed by `_<domain byte>` off the WhatsApp server, so a
  /// phone number and a LID with the same digits never share a session.
  final String name;
  final int device;

  /// The address of [jid]'s device, or null when [jid] is not a device
  /// that can hold a direct Signal session (a Messenger or interop device)
  /// or its user is not all letters and digits, which every WhatsApp user
  /// and LID is, and which keeps [fileName] inside its folder.
  static SignalAddress? of(Jid jid) =>
      _plainUser.hasMatch(jid.user) ? _of(jid) : null;

  static final _plainUser = RegExp(r'^[0-9A-Za-z]+$');

  static SignalAddress? _of(Jid jid) => switch (jid) {
    UserAtServerJid(:final user, :final server) => _named(user, server, 0),
    DeviceJid(:final user, :final server, :final device) => _named(
      user,
      server,
      device,
    ),
    MessengerDeviceJid() || InteropDeviceJid() => null,
  };

  /// whatsmeow's ActualAgent: the domain byte the server implies, which is
  /// 0 on the WhatsApp server whatever agent byte the JID carried.
  static SignalAddress _named(String user, JidServer server, int device) {
    final agent = JidDomain.values
        .where((domain) => domain.server == server)
        .firstOrNull
        ?.byte;
    return SignalAddress._(
      agent == null || agent == 0 ? user : '${user}_$agent',
      device,
    );
  }

  /// A file name for it: the name, a dot, the device.
  String get fileName => '$name.$device';

  /// The address [text] names, as [toString] writes it, or null when it is
  /// not one.
  static SignalAddress? parse(String text) {
    final match = _written.firstMatch(text);
    if (match == null) return null;
    final device = int.parse(match[2]!); // the pattern matched both groups
    return device <= 255 ? SignalAddress._(match[1]!, device) : null;
  }

  static final _written = RegExp(r'^([0-9A-Za-z]+(?:_[0-9]+)?)\.([0-9]{1,3})$');

  @override
  bool operator ==(Object other) =>
      other is SignalAddress && other.name == name && other.device == device;

  @override
  int get hashCode => Object.hash(name, device);

  @override
  String toString() => '$name.$device';
}
