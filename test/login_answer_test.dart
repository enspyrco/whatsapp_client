import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:test/test.dart';

/// The login answer a `<failure>` with [reason] is.
LoginRejected _refusal(String? reason) {
  final answer = LoginAnswer.parse(
    Node(
      'failure',
      attributes: {if (reason != null) 'reason': TextValue(reason)},
    ),
  );
  return answer! as LoginRejected; // cast-ok: a failure node parses as one
}

void main() {
  test('a too-old version is read as client outdated', () {
    final refusal = _refusal('405');
    expect(refusal.reason, LoginRefusalReason.clientOutdated);
    expect(refusal.deviceRemoved, isFalse);
    expect('$refusal', contains('whatsAppWebVersion'));
  });

  test("the credentials are dead for whatsmeow's three logout codes", () {
    for (final code in ['401', '403', '406']) {
      expect(_refusal(code).deviceRemoved, isTrue, reason: code);
    }
    expect(_refusal('402').deviceRemoved, isFalse);
  });

  test('a code whatsmeow does not name keeps its number', () {
    final refusal = _refusal('499');
    expect(refusal.reason, isNull);
    expect(refusal.code, 499);
    expect('$refusal', 'reason 499');
  });

  test('a failure with no reason says so', () {
    final refusal = _refusal(null);
    expect(refusal.code, isNull);
    expect('$refusal', 'reason none given');
  });
}
