// Encrypts what Go libsignal v0.2.3 encrypted, byte for byte, replaying
// the key pairs Go generated for the same party, and reads what the other
// Go party sent back. The vectors come from
// test/libsignal_oracle/signal_send_vectors_test.go, run as its header
// says; they hold only keys made for the test.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/signal/key_agreement.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_encrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_wire.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

String _toHex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

enum _Direction {
  send,
  receive,
  bundle;

  static _Direction parse(String text) =>
      values.where((v) => v.name == text).firstOrNull ??
      (throw JsonFieldException('direction', 'send, receive or bundle'));
}

Future<PreKeyBundle?> _bundle(JsonObject json, {Uint8List? signature}) {
  final id = json.integerOrNull('preKeyId');
  return PreKeyBundle.verify(
    registrationId: json.integer('registrationId'),
    identityKey: _hex(json.string('identityPublic')),
    signedPreKeyId: json.integer('signedPreKeyId'),
    signedPreKey: _hex(json.string('signedPreKeyPublic')),
    signature: signature ?? _hex(json.string('signedPreKeySignature')),
    oneTimePreKey: id == null
        ? null
        : (id: PreKeyId.parse(id)!, key: _hex(json.string('preKeyPublic'))),
  );
}

/// Both halves of the local party, drawing key pairs from one list in the
/// order Go drew them.
Future<(SignalEncrypter, SignalDecrypter, List<int>)> _local(
  JsonObject scenario,
) async {
  final local = scenario.object('local');
  final privates = [
    for (final k in scenario.strings('localKeyPrivates')) _hex(k),
  ];
  final drawn = [0];
  Future<X25519KeyPair> next() {
    if (drawn[0] >= privates.length) {
      fail('Dart generated more key pairs than Go did');
    }
    return X25519KeyPair.fromPrivateKey(privates[drawn[0]++]);
  }

  final identity = await X25519KeyPair.fromPrivateKey(
    _hex(local.string('identityPrivate')),
  );
  final preKeys = {
    for (final k in local.objects('preKeys'))
      PreKeyId.parse(k.integer('id'))!: _hex(k.string('private')),
  };
  return (
    SignalEncrypter(
      identity: identity,
      registrationId: local.integer('registrationId'),
      newKeyPair: next,
    ),
    SignalDecrypter(
      identity: identity,
      signedPreKeyId: local.integer('signedPreKeyId'),
      signedPreKey: await X25519KeyPair.fromPrivateKey(
        _hex(local.string('signedPreKeyPrivate')),
      ),
      oneTimePreKey: (id) async => switch (preKeys[id]) {
        final private? => X25519KeyPair.fromPrivateKey(private),
        null => null,
      },
      newRatchetKey: next,
    ),
    drawn,
  );
}

void main() {
  final vectors = JsonObject.decode(
    File('test/support/signal_send_vectors.json').readAsStringSync(),
  );
  final scenarios = vectors.objects('scenarios');

  for (final scenario in scenarios) {
    test('sends "${scenario.string('name')}" as Go did', () async {
      final (encrypter, decrypter, drawn) = await _local(scenario);
      SessionRecord? session;
      for (final (index, step) in scenario.objects('steps').indexed) {
        final reason = 'step $index';
        switch (_Direction.parse(step.string('direction'))) {
          case _Direction.bundle:
            final bundle = await _bundle(step.object('bundle'));
            expect(bundle, isNotNull, reason: reason);
            session = await encrypter.startSession(session, bundle!);
          case _Direction.send:
            final sent = await encrypter.encrypt(
              session!,
              _hex(step.string('plaintext')),
            );
            expect(
              _toHex(sent.ciphertext),
              step.string('bytes'),
              reason: reason,
            );
            expect(
              sent.isPreKeyMessage,
              step.string('kind') == 'pkmsg',
              reason: reason,
            );
            session = sent.session;
          case _Direction.receive:
            final bytes = _hex(step.string('bytes'));
            final read = step.string('kind') == 'pkmsg'
                ? await decrypter.decryptPreKeyMessage(
                    session,
                    PreKeySignalMessage.parse(bytes)!,
                  )
                : await decrypter.decryptMessage(
                    session,
                    SignalMessage.parse(bytes)!,
                  );
            expect(
              _toHex(read.plaintext),
              step.string('plaintext'),
              reason: reason,
            );
            session = read.session;
        }
        // Stored between every step, as the device stores it.
        session = await SessionRecord.fromJson(
          JsonObject.decode(jsonEncode(session.toJson())),
        );
      }
      expect(
        drawn[0],
        scenario.strings('localKeyPrivates').length,
        reason: 'Dart generated fewer key pairs than Go did',
      );
    });
  }

  final starts = scenarios.firstWhere(
    (s) => s.string('name') == 'starts a session from a bundle',
  );
  final bundleJson = starts.objects('steps').first.object('bundle');

  test('a bundle whose signature is off by one bit is refused', () async {
    final signature = _hex(bundleJson.string('signedPreKeySignature'));
    signature[10] ^= 0x01;
    expect(await _bundle(bundleJson, signature: signature), isNull);
  });

  test('a bundle signed over a different pre-key is refused', () async {
    final wrongKey = bundleJson.withFields({
      'signedPreKeyPublic': bundleJson.string('preKeyPublic'),
    });
    expect(await _bundle(wrongKey), isNull);
  });

  test('a session file written before sending existed still loads', () async {
    final (encrypter, _, _) = await _local(starts);
    final bundle = (await _bundle(bundleJson))!;
    final started = await encrypter.startSession(null, bundle);
    final old = await SessionRecord.fromJson(
      JsonObject.of({
        'current': started.current.toJson().without(['pendingPreKey']),
        'archived': const <Object>[],
      }),
    );
    expect(old.current.pendingPreKey, isNull);
  });
}
