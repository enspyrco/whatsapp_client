// A group named on a command line.
import 'package:whatsapp_client/whatsapp_client.dart';

/// The group [text] names, as `<group id>@g.us`, or null when it names
/// none.
UserAtServerJid? groupNamed(String text) => switch (Jid.parse(text)) {
  final UserAtServerJid jid when jid.server == JidServer.group => jid,
  UserAtServerJid() ||
  DeviceJid() ||
  MessengerDeviceJid() ||
  InteropDeviceJid() ||
  null => null,
};
