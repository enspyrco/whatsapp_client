// The messages this device sent lately, kept in memory so one can be
// encrypted again for a device that could not read it. Ported from
// whatsmeow c9d56b9 retry.go (addRecentMessage, getRecentMessage).
import 'dart:typed_data';

import '../binary/jid.dart';
import 'message_ids.dart';

/// A message as it was sent: [plaintext] is the waE2E.Message its chat's
/// members read, before padding.
final class SentCopy {
  SentCopy(this.chat, this.plaintext);

  final UserAtServerJid chat;
  final Uint8List plaintext;

  /// How many times each device has asked for it again.
  final Map<DeviceJid, int> _asked = {};

  /// Counts another request from [device] and returns how many that makes.
  int askedBy(DeviceJid device) => _asked[device] = (_asked[device] ?? 0) + 1;
}

/// The last [limit] messages sent, by id. They are gone once the client
/// ends, as whatsmeow's are unless it is given a store for them.
final class RecentlySent {
  /// whatsmeow's recentMessagesSize.
  static const int limit = 256;

  final Map<MessageId, SentCopy> _held = {};

  /// Keeps [copy] as the message [id], letting go of the oldest past
  /// [limit].
  void add(MessageId id, SentCopy copy) {
    _held[id] = copy;
    if (_held.length > limit) _held.remove(_held.keys.first);
  }

  SentCopy? operator [](MessageId id) => _held[id];
}
