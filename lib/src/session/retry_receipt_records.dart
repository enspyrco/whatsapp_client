// What this device has answered for each message that would not decrypt:
// which retry try each copy started, the stanza built for it, and whether
// the server is known to have it. docs/retry-try-design.md.
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;

import '../binary/jid.dart';
import '../binary/node.dart';
import '../signal/signal_decrypter.dart' show SignalDecryptException;
import 'incoming_message.dart';
import 'message_receipts.dart' show retryReceiptLimit;

/// Which message an entry is for. The id alone is the sender's choice, so
/// two senders could pick the same one.
typedef RetryKey = ({Jid chat, Jid sender, String id});

RetryKey retryKeyOf(IncomingMessage message) =>
    (chat: message.chat, sender: message.sender, id: message.id);

/// One copy of a message, told apart from the sender's re-encryptions of
/// it: SHA-256 over the sorted SHA-256s of its parts' ciphertexts, so the
/// parts' order and the stanza's attributes (offline, count) don't count.
final class CopyHash {
  const CopyHash._(this._hex);

  final String _hex;

  factory CopyHash.of(IncomingMessage message) {
    final digests = [
      for (final part in message.parts) sha256.convert(part.ciphertext).bytes,
    ]..sort(_compareBytes);
    return CopyHash._(
      sha256
          .convert(Uint8List.fromList([for (final d in digests) ...d]))
          .toString(),
    );
  }

  @override
  bool operator ==(Object other) => other is CopyHash && other._hex == _hex;

  @override
  int get hashCode => _hex.hashCode;

  @override
  String toString() => _hex.substring(0, 12);
}

int _compareBytes(List<int> a, List<int> b) {
  for (var i = 0; i < a.length && i < b.length; i++) {
    if (a[i] != b[i]) return a[i].compareTo(b[i]);
  }
  return a.length.compareTo(b.length);
}

/// Why a message was given up on.
sealed class AbandonReason {
  const AbandonReason();
}

/// It still would not decrypt after [retries] retry receipts. [error] says
/// why the last copy failed.
final class RetriesSpent extends AbandonReason {
  const RetriesSpent(this.retries, this.error);

  final int retries;
  final SignalDecryptException error;
}

/// The record was full, so its first failing copy was acked untracked.
final class RecordFull extends AbandonReason {
  const RecordFull();
}

/// Where a stanza's latest send went: the connection it was written on and
/// that connection's frame number for it. Written means queued on the
/// socket, not received.
typedef HandedOff = ({int connection, int frame});

/// A stanza built once and kept, so that every send of it is the same
/// bytes, even after the keys it was built from have changed.
final class KeptStanza {
  KeptStanza._(this.node);

  final Node node;

  /// Its latest send, or the ack that followed it; null until one is
  /// written.
  HandedOff? get handedOff => _handedOff;
  HandedOff? _handedOff;

  /// When the server was known to have read [handedOff]'s frame: a later
  /// ping was answered, or (for a send on an earlier connection) the
  /// offline queue ended without bringing the copy back.
  DateTime? get confirmedAt => _confirmedAt;
  DateTime? _confirmedAt;
}

/// One retry receipt: the try it asks for, the copy that made it, and the
/// receipt itself.
final class Issuance {
  Issuance._(this.attempt, this.startedBy, Node receipt)
    : receipt = KeptStanza._(receipt);

  final int attempt;
  final CopyHash startedBy;
  final KeptStanza receipt;
}

/// How a message with an entry ended.
sealed class Ending {
  const Ending();
}

/// It decrypted; the stanza is its delivery receipt.
final class Delivered extends Ending {
  const Delivered();
}

/// It decrypted to something refused; the stanza is the negative ack.
final class Refused extends Ending {
  const Refused();
}

/// It was given up on; the stanza is the plain ack.
final class Abandoned extends Ending {
  const Abandoned(this.reason);

  final RetriesSpent reason;
}

/// What the record holds for one message.
sealed class RetryState {
  KeptStanza get latest;
}

/// Retry receipts have gone (or are going) out, and no answer has
/// decrypted yet. [issued] is oldest first, and never empty.
final class Asking extends RetryState {
  Asking._(Issuance first) : issued = [first];

  final List<Issuance> issued;

  @override
  KeptStanza get latest => issued.last.receipt;
}

/// The message is done with; a copy that comes back gets [stanza] again.
final class Finished extends RetryState {
  Finished._(this.ending, Node node) : stanza = KeptStanza._(node);

  final Ending ending;
  final KeptStanza stanza;

  @override
  KeptStanza get latest => stanza;
}

/// What to do with a copy that won't decrypt, from the record.
sealed class CopyAnswer {
  const CopyAnswer();
}

/// Ack the copy; nothing new goes to the sender.
final class AckOnly extends CopyAnswer {
  const AckOnly();
}

/// The copy started [issuance], whose receipt hasn't gone out on this
/// connection: send that receipt again, then the ack.
final class SendIssuanceAgain extends CopyAnswer {
  const SendIssuanceAgain(this.issuance);

  final Issuance issuance;
}

/// The message is [finished], but its stanza hasn't gone out on this
/// connection: send it again.
final class SendEndingAgain extends CopyAnswer {
  const SendEndingAgain(this.finished);

  final Finished finished;
}

/// Ask the sender for try [attempt]: build its receipt, [RetryReceiptRecords.ask],
/// then send it.
final class NewAttempt extends CopyAnswer {
  const NewAttempt(this.attempt);

  final int attempt;
}

/// The next try would reach [retryReceiptLimit]: build the ack,
/// [RetryReceiptRecords.finish] with [Abandoned], then send it.
final class GiveUp extends CopyAnswer {
  const GiveUp(this.retries);

  final int retries;
}

/// A new message and a full record: ack it, untracked.
final class Untracked extends CopyAnswer {
  const Untracked();
}

/// One connection's hold on the record, and the only way to read or change
/// it. Every fact about a send (where it went, what a ping confirmed) is
/// judged against this lease's own [connection], so work a session left
/// queued when its connection ended can never be read against the next
/// connection's frames. [end] lets the next connection take the record.
final class RetryRecordsLease {
  RetryRecordsLease._(this._records, this.connection);

  final RetryReceiptRecords _records;

  /// The number of the connection this lease is for, from 1.
  final int connection;
  bool _ended = false;

  Map<RetryKey, RetryState> get _entries => _records._entries;

  void end() {
    if (_ended) return;
    _ended = true;
    _records._leased = false;
  }

  /// Whether [key] has an entry: a message that has failed before.
  bool tracks(RetryKey key) => _entries.containsKey(key);

  /// What to do with [copy] of [key], which won't decrypt and carries
  /// [count] (0 when it has none).
  CopyAnswer answer(RetryKey key, CopyHash copy, int count) {
    switch (_entries[key]) {
      case final Finished finished:
        return _here(finished.stanza)
            ? const AckOnly()
            : SendEndingAgain(finished);
      case Asking(:final issued):
        for (final issuance in issued) {
          if (issuance.startedBy == copy) {
            return _here(issuance.receipt)
                ? const AckOnly()
                : SendIssuanceAgain(issuance);
          }
        }
        final latest = issued.last.attempt;
        if (count > 0 && count < latest) return const AckOnly();
        return _attempt(count + 1 > latest + 1 ? count + 1 : latest + 1);
      case null:
        if (_entries.length >= _records.capacity) return const Untracked();
        return _attempt(count + 1);
    }
  }

  CopyAnswer _attempt(int attempt) =>
      attempt >= retryReceiptLimit ? GiveUp(attempt - 1) : NewAttempt(attempt);

  bool _here(KeptStanza stanza) => stanza.handedOff?.connection == connection;

  /// Notes try [attempt], started by [copy], with its built [receipt],
  /// before anything is sent.
  Issuance ask(RetryKey key, int attempt, CopyHash copy, Node receipt) {
    final issuance = Issuance._(attempt, copy, receipt);
    switch (_entries[key]) {
      case Asking(:final issued):
        issued.add(issuance);
      case Finished() || null:
        _entries[key] = Asking._(issuance);
    }
    return issuance;
  }

  /// Whether [key] ended [Delivered]: every part was handed over once.
  bool delivered(RetryKey key) => switch (_entries[key]) {
    Finished(ending: Delivered()) => true,
    Finished() || Asking() || null => false,
  };

  /// Notes that [key] ended as [ending], with [node] to answer any copy
  /// that comes back, before it is sent, and gives back the ending kept.
  /// [Delivered] is final: once a message is handed over, a later copy is
  /// answered with its first receipt and never ends it again. A message
  /// refused or given up on can still end delivered, if a sender's later
  /// copy decrypts.
  Finished finish(RetryKey key, Ending ending, Node node) =>
      switch (_entries[key]) {
        final Finished kept when kept.ending is Delivered => kept,
        Finished() ||
        Asking() ||
        null => _entries[key] = Finished._(ending, node),
      };

  /// [stanza] (or the ack after it) was written as [frame] on this
  /// lease's connection.
  void handedOff(KeptStanza stanza, int frame) {
    stanza
      .._handedOff = (connection: connection, frame: frame)
      .._confirmedAt = null;
  }

  /// The keep-alive ping written as [pingFrame] on this lease's connection
  /// was answered at [now]. One websocket is one ordered stream, so the
  /// server has read every frame of this connection before it. Entries
  /// past their grace go.
  void pingAnswered(int pingFrame, DateTime now) {
    for (final state in _entries.values) {
      final stanza = state.latest;
      if (stanza
          case KeptStanza(
            handedOff: (connection: final sentOn, :final frame),
            confirmedAt: null,
          )
          when sentOn == connection && frame < pingFrame) {
        stanza._confirmedAt = now;
      }
    }
    _entries.removeWhere((_, state) {
      final confirmed = state.latest.confirmedAt;
      if (confirmed == null) return false;
      final grace = switch (state) {
        Finished() => _records.finishedGrace,
        Asking() => _records.askingGrace,
      };
      return now.difference(confirmed) > grace;
    });
  }

  /// The server sent `<ib><offline/>` on this lease's connection:
  /// everything it held for this device has come. An unconfirmed entry
  /// whose latest stanza never went out, or went out only on an earlier
  /// connection, counts as confirmed at [now], since its copy did not come
  /// back. Stanzas sent on this connection or a later one are left alone.
  void offlineQueueEnded(DateTime now) {
    for (final state in _entries.values) {
      final stanza = state.latest;
      final sentOn = stanza.handedOff?.connection;
      if (stanza.confirmedAt == null &&
          (sentOn == null || sentOn < connection)) {
        stanza._confirmedAt = now;
      }
    }
  }
}

/// Every message that would not decrypt and is still remembered, in
/// memory only: a new process starts empty.
///
/// A caller that logs in again in the same process passes the same object
/// to each `LinkedSession.start`, so a copy resent at the next login finds
/// the try it already had. One session at a time may hold it.
final class RetryReceiptRecords {
  RetryReceiptRecords({
    this.capacity = 512,
    this.finishedGrace = const Duration(minutes: 10),
    this.askingGrace = const Duration(hours: 1),
  });

  /// The most messages held at once; a new one beyond it is [Untracked].
  final int capacity;

  /// How long a [Finished] entry stays once its stanza is confirmed: a
  /// sender's late re-encryption may still be on its way.
  final Duration finishedGrace;

  /// How long an [Asking] entry stays once its latest receipt is
  /// confirmed: nothing is pending on the server, only a sender who
  /// hasn't answered.
  final Duration askingGrace;

  final Map<RetryKey, RetryState> _entries = {};
  int _connections = 0;
  bool _leased = false;

  /// How many messages are held.
  int get length => _entries.length;

  /// Starts the next connection, and gives it the record: its lease is the
  /// only way to read or change an entry. Throws [StateError] while
  /// another session holds the record.
  RetryRecordsLease connected() {
    if (_leased) {
      throw StateError('another session holds these retry records');
    }
    _leased = true;
    return RetryRecordsLease._(this, ++_connections);
  }
}
