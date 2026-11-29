// The relay's one job: each received part that makes a LinkedEntry becomes
// one logbook entry of kind `whatsapp-linked-event`, written by the docking
// station's own encodeRelayedEvent so its reader reads it back.
import 'dart:convert';
import 'dart:typed_data';

import 'package:is_docking_station_api/is_docking_station_api.dart'
    show RelayedEventSource, encodeRelayedEvent;
import 'package:is_logbook_client/is_logbook_client.dart';
import 'package:is_whatsapp_linked_device_api/is_whatsapp_linked_device_api.dart';

import '../pairing/linked_account.dart';
import '../session/linked_entries.dart';
import '../session/received_message.dart';

/// Writes one entry that starts its own chain: [LogbookWriter.write] with no
/// previous.
typedef WritesLogbookEntry = Future<WriteResult> Function(
  Kind kind,
  List<int> body,
);

/// The source the docking station reads these entries under.
final whatsappLinked = RelayedEventSource.parse('whatsapp-linked')!;

/// What became of one received part.
sealed class PartRecording {
  const PartRecording();
}

/// [entry] is in the logbook as [id]. [already] when the writer had exactly
/// these bytes before: a redelivery of a part recorded once.
final class EntryRecorded extends PartRecording {
  const EntryRecorded(this.entry, this.id, {required this.already});

  final LinkedMessage entry;
  final ObjectId id;
  final bool already;
}

/// The part holds nothing to record: [writing] says why.
final class NothingRecorded extends PartRecording {
  const NothingRecorded(this.writing);

  final LinkedEntryWriting writing;
}

/// The writer didn't take the entry. Thrown from `deliver`, so the part is
/// not acknowledged and the server delivers it again.
final class EntryNotTaken implements Exception {
  const EntryNotTaken(this.result);

  final WriteResult result;

  @override
  String toString() => switch (result) {
    Written() || AlreadyRecorded() => 'taken',
    NotTip(:final tip) => 'not taken: not the tip, ${tip.hex} is',
    WriteRefused(:final why) => 'refused: $why',
    WriteFailed(:final why) => 'failed: $why',
    Unanswered(:final why) => 'unanswered: $why',
  };
}

/// Records [message], read for [account], through [write].
///
/// The event is stamped with the stanza's own send time, not the clock, so
/// a redelivered part makes the same bytes and the writer answers
/// [AlreadyRecorded] rather than recording it twice. A part that makes no
/// entry is [NothingRecorded] and is acknowledged: one that can't be read
/// yet would otherwise come back at every login.
Future<PartRecording> recordReceivedPart(
  ReceivedMessage message,
  LinkedAccount account,
  WritesLogbookEntry write,
) async {
  final writing = linkedEntryOf(message, account);
  final LinkedMessage entry;
  switch (writing) {
    case EntryWritten(entry: final written):
      entry = written;
    case NoEntry() || EntryNotWritten():
      return NothingRecorded(writing);
  }
  final (kind, body) = encodeRelayedEvent(
    whatsappLinked,
    at: entry.sentAt,
    bytes: Uint8List.fromList(utf8.encode(jsonEncode(entry.toJson()))),
  );
  final result = await write(kind, body);
  return switch (result) {
    Written(entry: final id) => EntryRecorded(entry, id, already: false),
    AlreadyRecorded(entry: final id) => EntryRecorded(entry, id, already: true),
    NotTip() ||
    WriteRefused() ||
    WriteFailed() ||
    Unanswered() => throw EntryNotTaken(result),
  };
}
