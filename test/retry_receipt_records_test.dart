// The retry record on its own: which answer each copy gets, when entries
// are confirmed and retired, and the one-session-at-a-time lease.
// docs/retry-try-design.md.
import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/incoming_message.dart';
import 'package:is_whatsapp_linked_device/src/session/retry_receipt_records.dart';
import 'package:test/test.dart';

final _sender = DeviceJid('100000000000009', JidDomain.lid, 9);
final _start = DateTime.utc(2026, 12, 5);

/// Copy [copy] of message [id]: its one part's ciphertext is [copy].
IncomingMessage _copy(String id, int copy, {int? count}) =>
    IncomingMessage.parse(
      Node(
        'message',
        attributes: {
          'from': JidValue(_sender),
          'id': TextValue(id),
          'type': const TextValue('text'),
        },
        content: ChildrenContent([
          Node(
            'enc',
            attributes: {
              'v': const TextValue('2'),
              'type': const TextValue('msg'),
              if (count != null) 'count': TextValue('$count'),
            },
            content: BytesContent([copy, copy >> 8, copy >> 16]),
          ),
        ]),
      ),
    )!;

Node _stanza(String name) => Node(name);

void main() {
  late RetryReceiptRecords records;
  late RetryRecordsLease lease;

  setUp(() {
    records = RetryReceiptRecords();
    lease = records.connected();
  });

  /// What the record says for [message], read as a session would.
  CopyAnswer answer(IncomingMessage message) => lease.answer(
    retryKeyOf(message),
    CopyHash.of(message),
    message.retryCount,
  );

  /// Asks for [attempt] for [message] and hands the receipt off as
  /// [frame], then the ack as [frame] + 1.
  Issuance askAndSend(IncomingMessage message, int attempt, int frame) {
    final issuance = lease.ask(
      retryKeyOf(message),
      attempt,
      CopyHash.of(message),
      _stanza('receipt-$attempt'),
    );
    lease
      ..handedOff(issuance.receipt, frame)
      ..handedOff(issuance.receipt, frame + 1);
    return issuance;
  }

  group('copy identity', () {
    test('ignores the order of parts and the stanza attributes', () {
      IncomingMessage twoParts(List<List<int>> ciphertexts, {int? count}) =>
          IncomingMessage.parse(
            Node(
              'message',
              attributes: {
                'from': JidValue(_sender),
                'id': const TextValue('m'),
                'offline': const TextValue('1'),
              },
              content: ChildrenContent([
                for (final bytes in ciphertexts)
                  Node(
                    'enc',
                    attributes: {
                      'v': const TextValue('2'),
                      'type': const TextValue('msg'),
                      if (count != null) 'count': TextValue('$count'),
                    },
                    content: BytesContent(bytes),
                  ),
              ]),
            ),
          )!;
      final a = CopyHash.of(
        twoParts([
          [1, 2],
          [3],
        ]),
      );
      final b = CopyHash.of(
        twoParts([
          [3],
          [1, 2],
        ], count: 2),
      );
      final c = CopyHash.of(
        twoParts([
          [1],
          [2, 3],
        ]),
      );
      expect(a, b);
      expect(a, isNot(c), reason: 'parts are hashed apart, not joined');
    });
  });

  group('answers', () {
    test('a first copy is attempt count + 1', () {
      expect(
        answer(_copy('m', 0)),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 1),
      );
      expect(
        answer(_copy('n', 0, count: 2)),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 3),
      );
    });

    test('the copy that started an issuance, sent here, gets only an ack; '
        'on the next connection it gets the same receipt', () {
      final c0 = _copy('m', 0);
      final issuance = askAndSend(c0, 1, 1);
      expect(answer(c0), isA<AckOnly>());
      lease.end();
      lease = records.connected();
      expect(
        answer(c0),
        isA<SendIssuanceAgain>().having(
          (a) => a.issuance,
          'issuance',
          same(issuance),
        ),
      );
    });

    test('an issuance whose receipt never went out is sent again, even on '
        'the same connection', () {
      final c0 = _copy('m', 0);
      final issuance = lease.ask(
        retryKeyOf(c0),
        1,
        CopyHash.of(c0),
        _stanza('receipt'),
      );
      expect(
        answer(c0),
        isA<SendIssuanceAgain>().having(
          (a) => a.issuance,
          'issuance',
          same(issuance),
        ),
      );
    });

    test('C0 issued, its ack failed, C1 made attempt 2, then C0 again: '
        'ack only', () {
      final c0 = _copy('m', 0);
      final first = lease.ask(
        retryKeyOf(c0),
        1,
        CopyHash.of(c0),
        _stanza('r1'),
      );
      lease.handedOff(first.receipt, 1); // the ack after it failed
      final c1 = _copy('m', 1, count: 1);
      expect(
        answer(c1),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 2),
      );
      askAndSend(c1, 2, 2);
      expect(answer(c0), isA<AckOnly>());
    });

    test('two count-stamped answers to one receipt: the second is ack '
        'only', () {
      askAndSend(_copy('m', 0), 1, 1);
      final c1 = _copy('m', 1, count: 1);
      expect(
        answer(c1),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 2),
      );
      askAndSend(c1, 2, 3);
      expect(answer(_copy('m', 2, count: 1)), isA<AckOnly>());
    });

    test('a count-less copy after attempt 1 becomes attempt 2', () {
      askAndSend(_copy('m', 0), 1, 1);
      expect(
        answer(_copy('m', 1)),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 2),
      );
    });

    test('a count ahead of the record wins', () {
      askAndSend(_copy('m', 0), 1, 1);
      expect(
        answer(_copy('m', 1, count: 3)),
        isA<NewAttempt>().having((a) => a.attempt, 'attempt', 4),
      );
    });

    test('the try that reaches the limit gives up', () {
      for (var attempt = 1; attempt <= 4; attempt++) {
        askAndSend(_copy('m', attempt), attempt, attempt * 2);
      }
      expect(
        answer(_copy('m', 9)),
        isA<GiveUp>().having((a) => a.retries, 'retries', 4),
      );
      expect(
        answer(_copy('n', 0, count: 4)),
        isA<GiveUp>().having((a) => a.retries, 'retries', 4),
      );
    });

    test('a finished message: ack only once its stanza went out here, '
        'its own stanza again on a new connection', () {
      final c0 = _copy('m', 0);
      askAndSend(c0, 1, 1);
      final finished = lease.finish(
        retryKeyOf(c0),
        const Refused(),
        _stanza('nack'),
      );
      expect(
        answer(_copy('m', 5)),
        isA<SendEndingAgain>().having(
          (a) => a.finished,
          'finished',
          same(finished),
        ),
        reason: 'the nack has not gone out yet',
      );
      lease.handedOff(finished.stanza, 9);
      expect(answer(_copy('m', 5)), isA<AckOnly>());
      lease.end();
      lease = records.connected();
      expect(
        answer(_copy('m', 5)),
        isA<SendEndingAgain>().having(
          (a) => a.finished.stanza.node.tag,
          'node',
          'nack',
        ),
      );
    });

    test('a delivered ending is final; a refused or abandoned one can still '
        'end delivered', () {
      final key = retryKeyOf(_copy('m', 0));
      askAndSend(_copy('m', 0), 1, 1);
      final receipt = lease.finish(key, const Delivered(), _stanza('receipt'));
      expect(
        lease.finish(key, const Refused(), _stanza('nack')),
        same(receipt),
      );
      expect(lease.delivered(key), isTrue);

      final other = retryKeyOf(_copy('n', 0));
      askAndSend(_copy('n', 0), 1, 3);
      lease.finish(other, const Refused(), _stanza('nack'));
      expect(lease.delivered(other), isFalse);
      lease.finish(other, const Delivered(), _stanza('receipt'));
      expect(lease.delivered(other), isTrue);
    });

    test('a full record leaves a new message untracked, and keeps every '
        'entry it has', () {
      records = RetryReceiptRecords(capacity: 2);
      lease = records.connected();
      askAndSend(_copy('a', 0), 1, 1);
      askAndSend(_copy('b', 0), 1, 3);
      expect(answer(_copy('c', 0)), isA<LeaveOnServer>());
      expect(records.length, 2);
      expect(answer(_copy('a', 1)), isA<NewAttempt>());
    });
  });

  group('confirmation and retirement', () {
    test('a ping written after the ack confirms the entry; one written '
        'before it does not, even when answered after', () {
      final c0 = _copy('m', 0);
      final issuance = askAndSend(c0, 1, 5); // receipt 5, ack 6
      lease.pingAnswered(6, _start);
      expect(issuance.receipt.confirmedAt, isNull, reason: 'ping 6 is the ack');
      lease.pingAnswered(4, _start);
      expect(issuance.receipt.confirmedAt, isNull);
      lease.pingAnswered(7, _start);
      expect(issuance.receipt.confirmedAt, _start);
    });

    test('a confirmed Finished entry goes after its grace, an Asking one '
        'after its longer grace', () {
      final done = _copy('done', 0);
      askAndSend(done, 1, 1);
      final finished = lease.finish(
        retryKeyOf(done),
        const Delivered(),
        _stanza('receipt'),
      );
      lease.handedOff(finished.stanza, 3);
      askAndSend(_copy('asking', 0), 1, 4);
      lease.pingAnswered(10, _start);
      expect(records.length, 2);

      lease.pingAnswered(11, _start.add(const Duration(minutes: 10)));
      expect(records.length, 2, reason: 'not yet past ten minutes');
      lease.pingAnswered(12, _start.add(const Duration(minutes: 11)));
      expect(lease.tracks(retryKeyOf(done)), isFalse);
      expect(records.length, 1);

      lease.pingAnswered(13, _start.add(const Duration(minutes: 59)));
      expect(records.length, 1);
      lease.pingAnswered(14, _start.add(const Duration(minutes: 61)));
      expect(records.length, 0);
    });

    test('a resend restarts the grace', () {
      final c0 = _copy('m', 0);
      final issuance = askAndSend(c0, 1, 1);
      lease.pingAnswered(5, _start);
      lease.end();
      lease = records.connected();
      lease
        ..handedOff(issuance.receipt, 1)
        ..handedOff(issuance.receipt, 2);
      expect(issuance.receipt.confirmedAt, isNull);
      lease.pingAnswered(3, _start.add(const Duration(minutes: 50)));
      lease.pingAnswered(4, _start.add(const Duration(minutes: 70)));
      expect(records.length, 1, reason: 'confirmed again at minute 50');
    });

    test('2,000 failing messages over hours never fill the record', () {
      // 360 an hour, under the 512 an Asking hour holds: one message every
      // ten seconds, a ping every thirty.
      var frame = 0;
      var now = _start;
      var most = 0;
      for (var message = 0; message < 2000; message++) {
        final copy = _copy('m$message', message);
        expect(answer(copy), isA<NewAttempt>(), reason: 'message $message');
        askAndSend(copy, 1, frame += 2);
        now = now.add(const Duration(seconds: 10));
        if (message % 3 == 2) lease.pingAnswered(++frame, now);
        if (records.length > most) most = records.length;
      }
      expect(most, lessThan(512));
      expect(
        most,
        greaterThan(350),
        reason: 'an hour of messages is held, so the grace is what bounds it',
      );
    });

    test('more than 512 failing messages inside an hour fill it', () {
      var frame = 0;
      var now = _start;
      CopyAnswer? last;
      for (var message = 0; message < 600; message++) {
        final copy = _copy('m$message', message);
        last = answer(copy);
        if (last is LeaveOnServer) break;
        askAndSend(copy, 1, frame += 2);
        now = now.add(const Duration(seconds: 5));
        lease.pingAnswered(++frame, now);
      }
      expect(last, isA<LeaveOnServer>());
      expect(records.length, 512);
    });

    test('an unconfirmed entry from an earlier connection is confirmed at '
        "this connection's offline marker, not before, then retires", () {
      final c0 = _copy('m', 0);
      final issuance = askAndSend(c0, 1, 1);
      lease.end();
      lease = records.connected();
      lease.pingAnswered(100, _start);
      lease.pingAnswered(101, _start.add(const Duration(hours: 5)));
      expect(
        issuance.receipt.confirmedAt,
        isNull,
        reason: 'frames of connection 1',
      );
      expect(records.length, 1);

      final marker = _start.add(const Duration(hours: 6));
      lease.offlineQueueEnded(marker);
      expect(issuance.receipt.confirmedAt, marker);
      lease.pingAnswered(102, marker.add(const Duration(minutes: 61)));
      expect(records.length, 0);
    });

    test('the offline marker leaves entries sent on this connection to '
        'the pings', () {
      lease.end();
      lease = records.connected();
      final issuance = askAndSend(_copy('m', 0), 1, 1);
      lease.offlineQueueEnded(_start);
      expect(issuance.receipt.confirmedAt, isNull);
    });

    test('an entry whose stanza never went out counts as confirmed at the '
        'next offline marker', () {
      final c0 = _copy('m', 0);
      final issuance = lease.ask(
        retryKeyOf(c0),
        1,
        CopyHash.of(c0),
        _stanza('r'),
      );
      lease.end();
      lease = records.connected();
      lease.offlineQueueEnded(_start);
      expect(issuance.receipt.confirmedAt, _start);
    });
  });

  group('the lease', () {
    test("a ping or offline marker from the last connection's lease, run "
        'late, confirms nothing sent on this one', () {
      final old = lease..end();
      lease = records.connected();
      final issuance = askAndSend(_copy('m', 0), 1, 1);
      old
        ..pingAnswered(50, _start)
        ..offlineQueueEnded(_start);
      expect(issuance.receipt.confirmedAt, isNull);
      lease.pingAnswered(3, _start);
      expect(issuance.receipt.confirmedAt, _start);
    });

    test('a second lease while one is held is refused', () {
      expect(records.connected, throwsStateError);
      lease.end();
      expect(records.connected(), isA<RetryRecordsLease>());
    });

    test('ending a lease twice frees it once', () {
      lease
        ..end()
        ..end();
      final second = records.connected();
      lease.end();
      expect(
        records.connected,
        throwsStateError,
        reason: 'second still holds it',
      );
      second.end();
    });
  });
}
