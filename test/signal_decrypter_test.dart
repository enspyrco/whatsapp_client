// Decrypts what Go libsignal v0.2.3 encrypted, in the order its own
// receiver decrypted it, replaying the ratchet keys that receiver
// generated. The vectors come from test/libsignal_oracle/, run as its
// header says; they hold only keys made for the test.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:is_whatsapp_linked_device/src/binary/jid.dart';
import 'package:is_whatsapp_linked_device/src/signal/key_agreement.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session_files.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_wire.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// One delivery the Go receiver decrypted.
final class _Delivery {
  _Delivery.fromJson(JsonObject json)
    : preKeyMessage = switch (EncryptionKindName.parse(json.string('kind'))) {
        EncryptionKindName.pkmsg => true,
        EncryptionKindName.msg => false,
        null => throw JsonFieldException('kind', 'pkmsg or msg'),
      },
      bytes = _hex(json.string('bytes')),
      plaintext = _hex(json.string('plaintext')),
      startsSession = json.boolean('startsSession');

  final bool preKeyMessage;
  final Uint8List bytes;
  final Uint8List plaintext;

  /// Whether the Go receiver set up a session with it.
  final bool startsSession;
}

enum EncryptionKindName {
  pkmsg,
  msg;

  static EncryptionKindName? parse(String text) =>
      values.where((v) => v.name == text).firstOrNull;
}

final class _Scenario {
  _Scenario.fromJson(JsonObject json)
    : name = json.string('name'),
      bob = json.object('bob'),
      ratchetPrivates = [
        for (final k in json.strings('bobRatchetPrivates')) _hex(k),
      ],
      deliveries = [
        for (final d in json.objects('deliveries')) _Delivery.fromJson(d),
      ];

  final String name;
  final JsonObject bob;
  final List<Uint8List> ratchetPrivates;
  final List<_Delivery> deliveries;

  int get signedPreKeyId => bob.integer('signedPreKeyId');

  Map<PreKeyId, Uint8List> get preKeys => {
    for (final k in bob.objects('preKeys'))
      PreKeyId.parse(k.integer('id'))!: _hex(k.string('private')),
  };

  /// Bob's decrypter, handing out the Go receiver's ratchet keys in order;
  /// [generated] counts them. With [replay] false it makes random ones, for
  /// messages that fail after the ratchet steps.
  Future<(SignalDecrypter, List<int>)> decrypter({
    Set<PreKeyId> without = const {},
    bool replay = true,
  }) async {
    final generated = [0];
    final keys = preKeys;
    return (
      SignalDecrypter(
        identity: await X25519KeyPair.fromPrivateKey(
          _hex(bob.string('identityPrivate')),
        ),
        signedPreKeyId: signedPreKeyId,
        signedPreKey: await X25519KeyPair.fromPrivateKey(
          _hex(bob.string('signedPreKeyPrivate')),
        ),
        oneTimePreKey: (id) async {
          final private = keys[id];
          if (private == null || without.contains(id)) return null;
          return X25519KeyPair.fromPrivateKey(private);
        },
        newRatchetKey: () {
          if (!replay) return X25519KeyPair.generate();
          final next = generated[0]++;
          if (next >= ratchetPrivates.length) {
            fail('Dart generated more ratchet keys than Go did');
          }
          return X25519KeyPair.fromPrivateKey(ratchetPrivates[next]);
        },
      ),
      generated,
    );
  }
}

Future<Decrypted> _deliver(
  SignalDecrypter decrypter,
  SessionRecord? session,
  _Delivery delivery,
) => delivery.preKeyMessage
    ? decrypter.decryptPreKeyMessage(
        session,
        PreKeySignalMessage.parse(delivery.bytes)!,
      )
    : decrypter.decryptMessage(session, SignalMessage.parse(delivery.bytes)!);

/// The fields only sending reads, which no decryption can check.
List<Object> _sendingHalf(SessionState state) => [
  state.senderChain.key,
  state.senderChain.index,
  state.senderRatchet.publicKey,
  state.previousCounter,
  state.remoteRegistrationId,
];

Matcher _fails(DecryptFailure failure) => throwsA(
  isA<SignalDecryptException>().having((e) => e.failure, 'failure', failure),
);

void main() {
  final scenarios = [
    for (final s in JsonObject.decode(
      File('test/support/signal_vectors.json').readAsStringSync(),
    ).objects('scenarios'))
      _Scenario.fromJson(s),
  ];
  _Scenario named(String start) =>
      scenarios.singleWhere((s) => s.name.startsWith(start));
  final reordered = named('one-time pre-key, reordered');
  final renewed = named('a new session');
  final signedOnly = named('signed pre-key only');

  for (final scenario in scenarios) {
    test('decrypts every delivery of "${scenario.name}" as Go did', () async {
      final (decrypter, generated) = await scenario.decrypter();
      SessionRecord? session;
      for (final (i, delivery) in scenario.deliveries.indexed) {
        final result = await _deliver(decrypter, session, delivery);
        expect(result.plaintext, delivery.plaintext, reason: 'delivery $i');
        session = result.session;
        final preKey = delivery.preKeyMessage
            ? PreKeySignalMessage.parse(delivery.bytes)!.preKeyId
            : null;
        expect(
          result.usedPreKey,
          delivery.startsSession ? preKey : isNull,
          reason: 'delivery $i',
        );
      }
      expect(generated[0], scenario.ratchetPrivates.length);
    });
  }

  for (final scenario in scenarios) {
    test('"${scenario.name}" decrypts as Go did when the session is saved '
        'and read back between deliveries', () async {
      final (decrypter, _) = await scenario.decrypter();
      SessionRecord? session;
      for (final (i, delivery) in scenario.deliveries.indexed) {
        final result = await _deliver(decrypter, session, delivery);
        expect(result.plaintext, delivery.plaintext, reason: 'delivery $i');
        final saved = jsonEncode(result.session.toJson());
        session = await SessionRecord.fromJson(JsonObject.decode(saved));
        expect(jsonEncode(session.toJson()), saved, reason: 'delivery $i');
        final states = [result.session.current, ...result.session.archived];
        final restored = [session.current, ...session.archived];
        expect(restored, hasLength(states.length), reason: 'delivery $i');
        for (final (j, state) in states.indexed) {
          expect(
            _sendingHalf(restored[j]),
            _sendingHalf(state),
            reason: 'delivery $i, state $j',
          );
        }
      }
    });
  }

  test(
    'previousCounter, 0 until this device sends, is saved and read back',
    () async {
      final (decrypter, _) = await signedOnly.decrypter();
      final first = await _deliver(
        decrypter,
        null,
        signedOnly.deliveries.first,
      );
      final json = first.session.toJson();
      final current = JsonObject.parse(json.raw('current'))!;
      final sent = json.withFields({
        'current': current.withFields({'previousCounter': 7}),
      });
      final restored = await SessionRecord.fromJson(
        JsonObject.decode(jsonEncode(sent)),
      );
      expect(restored.current.previousCounter, 7);
      expect(jsonEncode(restored.toJson()), jsonEncode(sent));
    },
  );

  test('a saved session with a key of the wrong length is refused', () async {
    final (decrypter, _) = await signedOnly.decrypter();
    final first = await _deliver(decrypter, null, signedOnly.deliveries.first);
    final json = first.session.toJson();
    final current = JsonObject.parse(json.raw('current'))!;
    final short = json.withFields({
      'current': current.withFields({'rootKey': 'AAAA'}),
    });
    await expectLater(
      SessionRecord.fromJson(JsonObject.decode(jsonEncode(short))),
      throwsA(
        isA<JsonFieldException>().having((e) => e.field, 'field', 'rootKey'),
      ),
    );
  });

  test(
    'session files are owner-only, one per address, and read back',
    () async {
      final dir = await Directory.systemTemp.createTemp('signal_sessions');
      addTearDown(() => dir.delete(recursive: true));
      final files = SignalSessionFiles(Directory('${dir.path}/sessions'));
      final lid = SignalAddress.of(
        DeviceJid('100000000000004', JidDomain.lid, 0),
      )!;
      final phone = SignalAddress.of(
        DeviceJid('61400000000', JidDomain.whatsapp, 0),
      )!;
      expect(await files.load(lid), isNull);

      final (decrypter, _) = await signedOnly.decrypter();
      final first = await _deliver(
        decrypter,
        null,
        signedOnly.deliveries.first,
      );
      await files.save(lid, first.session);

      final file = File('${dir.path}/sessions/100000000000004_1.0.json');
      expect(((await file.stat()).mode & 0x1ff).toRadixString(8), '600');
      final folder = Directory('${dir.path}/sessions');
      expect(((await folder.stat()).mode & 0x1ff).toRadixString(8), '700');
      expect(
        jsonEncode((await files.load(lid))!.toJson()),
        jsonEncode(first.session.toJson()),
      );
      expect(await files.load(phone), isNull);
    },
  );

  test('a late message from a replaced session promotes it back', () async {
    final (decrypter, _) = await renewed.decrypter();
    SessionRecord? session;
    final bases = <String>[];
    for (final delivery in renewed.deliveries) {
      session = (await _deliver(decrypter, session, delivery)).session;
      bases.add(session.current.baseKey.join(','));
    }
    final [first, second, late, again] = bases;
    expect(second, isNot(first));
    expect(late, first);
    expect(again, second);
    expect(session!.archived, hasLength(1));
  });

  test('a duplicate is refused without trying the archived sessions', () async {
    // Trying one would step its ratchet and ask for a key Go never made.
    final (decrypter, generated) = await renewed.decrypter();
    SessionRecord? session;
    for (final delivery in renewed.deliveries) {
      session = (await _deliver(decrypter, session, delivery)).session;
    }
    await expectLater(
      _deliver(decrypter, session, renewed.deliveries.last),
      _fails(DecryptFailure.duplicate),
    );
    expect(generated[0], renewed.ratchetPrivates.length);
  });

  test('the live case carries a one-time pre-key; the other does not', () {
    expect(
      PreKeySignalMessage.parse(reordered.deliveries.first.bytes)!.preKeyId,
      PreKeyId.parse(1),
    );
    expect(
      PreKeySignalMessage.parse(signedOnly.deliveries.first.bytes)!.preKeyId,
      isNull,
    );
  });

  group('refuses, leaving the session as it was:', () {
    Future<(SignalDecrypter, SessionRecord)> afterFirst() async {
      final (decrypter, _) = await reordered.decrypter(replay: false);
      final first = await _deliver(decrypter, null, reordered.deliveries.first);
      return (decrypter, first.session);
    }

    test('a delivery seen before', () async {
      final (decrypter, session) = await afterFirst();
      await expectLater(
        _deliver(decrypter, session, reordered.deliveries.first),
        _fails(DecryptFailure.duplicate),
      );
    });

    test('a changed byte anywhere the MAC covers', () async {
      final (decrypter, session) = await afterFirst();
      final message = reordered.deliveries[3]; // the first msg
      for (final at in [0, 5, message.bytes.length - 9]) {
        final bytes = Uint8List.fromList(message.bytes);
        bytes[at] ^= 0x01;
        final parsed = SignalMessage.parse(bytes);
        if (parsed == null) continue; // no longer a SignalMessage at all
        await expectLater(
          decrypter.decryptMessage(session, parsed),
          _fails(DecryptFailure.badMac),
          reason: 'byte $at',
        );
      }
      final next = await _deliver(decrypter, session, reordered.deliveries[1]);
      expect(next.plaintext, reordered.deliveries[1].plaintext);
    });

    test('a changed MAC on a message not read yet', () async {
      final (decrypter, session) = await afterFirst();
      final unread = reordered.deliveries[1];
      final inner = PreKeySignalMessage.parse(unread.bytes)!.message;
      final mac = Uint8List.fromList(inner.mac)..[0] ^= 0x80;
      final forged = SignalMessage.parse(
        Uint8List.fromList([...inner.macInput, ...mac]),
      )!;
      await expectLater(
        decrypter.decryptMessage(session, forged),
        _fails(DecryptFailure.badMac),
      );
      // The forgery used none of the session's keys: the real one still reads.
      final next = await _deliver(decrypter, session, unread);
      expect(next.plaintext, unread.plaintext);
    });
  });

  test('a one-time pre-key this device no longer holds', () async {
    final (decrypter, _) = await reordered.decrypter(
      without: {PreKeyId.parse(1)!},
    );
    await expectLater(
      _deliver(decrypter, null, reordered.deliveries.first),
      _fails(DecryptFailure.unknownOneTimePreKey),
    );
  });

  group('a one-time pre-key id reissued to a new key', () {
    Future<SignalDecrypter> reissued(
      Future<X25519KeyPair?> Function(PreKeyId id) oneTimePreKey,
    ) async {
      final (real, _) = await reordered.decrypter(replay: false);
      return SignalDecrypter(
        identity: real.identity,
        signedPreKeyId: reordered.signedPreKeyId,
        signedPreKey: real.signedPreKey,
        oneTimePreKey: oneTimePreKey,
      );
    }

    test('fails the MAC of a message built on the old key, before '
        'anything is returned to keep', () async {
      final replacement = await X25519KeyPair.generate();
      final decrypter = await reissued((_) async => replacement);
      await expectLater(
        _deliver(decrypter, null, reordered.deliveries.first),
        _fails(DecryptFailure.badMac),
      );
    });

    test('is never looked up for a message whose session is already '
        'held', () async {
      final (real, _) = await reordered.decrypter();
      final first = await _deliver(real, null, reordered.deliveries.first);
      final decrypter = await reissued(
        (id) => fail('looked up pre-key $id, which a held session skips'),
      );
      final second = await _deliver(
        decrypter,
        first.session,
        reordered.deliveries[1],
      );
      expect(second.plaintext, reordered.deliveries[1].plaintext);
      expect(second.usedPreKey, isNull);
    });
  });

  test('a signed pre-key this device does not have', () async {
    final (real, _) = await reordered.decrypter();
    final decrypter = SignalDecrypter(
      identity: real.identity,
      signedPreKeyId: reordered.signedPreKeyId + 1,
      signedPreKey: real.signedPreKey,
      oneTimePreKey: real.oneTimePreKey,
    );
    await expectLater(
      _deliver(decrypter, null, reordered.deliveries.first),
      _fails(DecryptFailure.unknownSignedPreKey),
    );
  });

  test('a message with no session', () async {
    final (decrypter, _) = await reordered.decrypter();
    await expectLater(
      _deliver(decrypter, null, reordered.deliveries[3]),
      _fails(DecryptFailure.noSession),
    );
  });

  test('a session from a different pre-key message', () async {
    final (decrypter, _) = await reordered.decrypter();
    final other = await (await signedOnly.decrypter()).$1.decryptPreKeyMessage(
      null,
      PreKeySignalMessage.parse(signedOnly.deliveries.first.bytes)!,
    );
    await expectLater(
      _deliver(decrypter, other.session, reordered.deliveries[3]),
      _fails(DecryptFailure.badMac),
    );
  });

  group('parse', () {
    test('reads only version 3', () {
      final bytes = Uint8List.fromList(reordered.deliveries[3].bytes);
      expect(SignalMessage.parse(bytes), isNotNull);
      for (final version in [0x23, 0x43]) {
        bytes[0] = version;
        expect(SignalMessage.parse(bytes), isNull, reason: '$version');
      }
    });

    test('refuses a pre-key message with a Kyber key, and says so', () {
      final plain = reordered.deliveries.first.bytes;
      expect(PreKeySignalMessage.usesKyber(plain), isFalse);
      // Field 8 (kyberCiphertext), length-delimited, 2 bytes.
      final kyber = Uint8List.fromList([...plain, 0x42, 0x02, 0xab, 0xcd]);
      expect(PreKeySignalMessage.usesKyber(kyber), isTrue);
      expect(PreKeySignalMessage.parse(kyber), isNull);
    });

    test('refuses truncated messages', () {
      final pk = reordered.deliveries.first.bytes;
      final msg = reordered.deliveries[3].bytes;
      expect(PreKeySignalMessage.parse(pk.sublist(0, 1)), isNull);
      expect(SignalMessage.parse(msg.sublist(0, 8)), isNull);
      expect(PreKeySignalMessage.parse(pk.sublist(0, pk.length - 20)), isNull);
    });
  });
}
