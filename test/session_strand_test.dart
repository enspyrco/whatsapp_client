// The session strand: one piece of work at a time, for as long as its
// session lives.
import 'dart:async';

import 'package:is_whatsapp_linked_device/src/connection/connection.dart'
    show ConnectionClosed;
import 'package:is_whatsapp_linked_device/src/session/retry_receipt_records.dart';
import 'package:is_whatsapp_linked_device/src/session/session_strand.dart';
import 'package:test/test.dart';

void main() {
  late SessionStrand strand;

  setUp(() => strand = SessionStrand(RetryReceiptRecords().connected()));

  test('runs work one piece after another', () async {
    final order = <String>[];
    final first = Completer<void>();
    final a = strand.run((_) async {
      await first.future;
      order.add('a');
    });
    final b = strand.run((_) async => order.add('b'));
    await Future<void>.delayed(Duration.zero);
    expect(order, isEmpty);
    first.complete();
    await Future.wait([a, b]);
    expect(order, ['a', 'b']);
  });

  test('close waits for work already taken, then takes no more', () async {
    final release = Completer<void>();
    var finished = false;
    final inFlight = strand.run((_) async {
      await release.future;
      finished = true;
    });
    var closed = false;
    final closing = strand.close().then((_) => closed = true);
    await Future<void>.delayed(Duration.zero);
    expect(closed, isFalse, reason: 'work in flight');

    var ranLate = false;
    await expectLater(
      strand.run((_) async => ranLate = true),
      throwsA(isA<ConnectionClosed>()),
    );
    release.complete();
    await Future.wait([inFlight, closing]);
    expect(finished, isTrue);
    expect(ranLate, isFalse, reason: 'work offered after close never runs');
  });

  test('a failed piece does not stop the next one', () async {
    final failing = strand.run<void>((_) async => throw StateError('bug'));
    await expectLater(failing, throwsStateError);
    expect(await strand.run((_) async => 7), 7);
  });
}
