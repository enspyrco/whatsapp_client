// The two small pieces of a send: the message id, checked against a hash
// worked out with shasum over the same bytes, and the server's ack.
import 'dart:math';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/session/message_ids.dart';
import 'package:is_whatsapp_linked_device/src/session/message_send_acks.dart';
import 'package:test/test.dart';

/// A Random that only ever draws 0.
final class _Zeros implements Random {
  @override
  int nextInt(int max) => 0;

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

Node _ack(Map<String, String> attributes, {String tag = 'ack'}) => Node(
  tag,
  attributes: {
    for (final MapEntry(:key, :value) in attributes.entries)
      key: TextValue(value),
  },
);

void main() {
  group('message ids', () {
    final now = DateTime.utc(2026, 11, 28, 8);

    test('hash the time, the phone number and 16 random bytes', () {
      // printf <be64 1795852800> '61400000000@c.us' <16 zero bytes>
      //   | shasum -a 256, first 18 hex digits
      expect(
        newMessageId(now: now, ownUser: '61400000000', random: _Zeros()).value,
        '3EB03DDADBA41D0F9E1DBA',
      );
    });

    test('differ with the random bytes', () {
      final random = Random(1);
      final ids = {
        for (var i = 0; i < 20; i++)
          newMessageId(now: now, ownUser: '61400000000', random: random).value,
      };
      expect(ids, hasLength(20));
      expect(ids, everyElement(matches(RegExp(r'^3EB0[0-9A-F]{18}$'))));
    });
  });

  group('message acks', () {
    test('read the id, time, error and participant hash', () {
      final ack = messageSendAckOf(
        _ack({
          'class': 'message',
          'id': '3EB0AA',
          't': '1795852800',
          'error': '479',
          'phash': '2:abc',
        }),
      )!;
      expect(ack.id.value, '3EB0AA');
      expect(ack.at, DateTime.utc(2026, 11, 28, 8));
      expect(ack.error, 479);
      expect(ack.phash, '2:abc');
    });

    test('an error of 0 is no error, as whatsmeow reads it', () {
      final ack = messageSendAckOf(
        _ack({'class': 'message', 'id': 'x', 'error': '0'}),
      )!;
      expect(ack.error, isNull);
      expect(ack.at, isNull);
      expect(ack.phash, isNull);
    });

    test('only a message ack with an id is one', () {
      expect(messageSendAckOf(_ack({'class': 'receipt', 'id': 'x'})), isNull);
      expect(messageSendAckOf(_ack({'class': 'message'})), isNull);
      expect(
        messageSendAckOf(_ack({'class': 'message', 'id': 'x'}, tag: 'iq')),
        isNull,
      );
    });
  });
}
