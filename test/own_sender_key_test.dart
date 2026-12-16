// This device's own sender key against Go libsignal v0.2.3: started from
// the same chain, it writes the same distribution message and the same
// group messages, byte for byte up to the signing key and signature, which
// are random. The vectors are the ones sender_keys_test.dart reads.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/signal/own_sender_key.dart';
import 'package:whatsapp_client/src/signal/own_sender_key_files.dart';
import 'package:whatsapp_client/src/signal/sender_key_files.dart';
import 'package:whatsapp_client/src/signal/sender_keys.dart';
import 'package:whatsapp_client/src/signal/signal_address.dart';
import 'package:whatsapp_client/src/signal/signal_decrypter.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// What Go sent in the scenario [name]: its first distribution message,
/// and every message its receiver read.
({Uint8List distribution, List<({Uint8List bytes, Uint8List plaintext})> sent})
_goSender(String name) {
  final scenario = JsonObject.decode(
    File('test/support/group_vectors.json').readAsStringSync(),
  ).objects('scenarios').firstWhere((s) => s.string('name') == name);
  final [first, ...rest] = scenario.objects('deliveries');
  return (
    distribution: _hex(first.string('bytes')),
    sent: [
      for (final delivery in rest)
        if (delivery.stringOrNull('plaintext') case final plaintext?)
          (bytes: _hex(delivery.string('bytes')), plaintext: _hex(plaintext)),
    ],
  );
}

/// A key with a new signing key, whose id and chain are those Go gave out
/// in [distribution].
Future<OwnSenderKey> _continuing(Uint8List distribution) async {
  final given = SenderKeyDistribution.parse(distribution)!;
  final fresh = (await OwnSenderKey.generate()).toJson();
  return OwnSenderKey.fromJson(
    fresh.withFields({
      'keyId': given.keyId,
      'chain': SenderChainKey(given.iteration, given.chainKey).toJson(),
    }),
  );
}

void main() {
  // The signing key ends a distribution; the signature ends a message.
  List<int> beforeKey(Uint8List bytes) => bytes.sublist(0, bytes.length - 32);
  List<int> beforeSignature(Uint8List bytes) =>
      bytes.sublist(0, bytes.length - senderKeySignatureLength);

  test('writes the distribution Go writes, but for the signing key', () async {
    final go = _goSender('in order, then reordered and a duplicate');
    final key = await _continuing(go.distribution);
    expect(beforeKey(key.distribution()), beforeKey(go.distribution));
  });

  test('writes the messages Go writes, but for the signature', () async {
    final go = _goSender('in order, then reordered and a duplicate');
    final byPlace = {
      for (final message in go.sent)
        SenderKeyMessage.parse(message.bytes)!.iteration: message,
    };
    var key = await _continuing(go.distribution);
    for (var place = 0; place < 6; place++) {
      final theirs = byPlace[place]!;
      final ours = await key.encrypt(theirs.plaintext);
      expect(beforeSignature(ours.ciphertext), beforeSignature(theirs.bytes));
      key = ours.next;
    }
  });

  test('writes a message of several blocks as Go does', () async {
    final go = _goSender('a long message');
    final key = await _continuing(go.distribution);
    final ours = await key.encrypt(go.sent.single.plaintext);
    expect(
      beforeSignature(ours.ciphertext),
      beforeSignature(go.sent.single.bytes),
    );
  });

  test('a device given the key reads what follows, not before', () async {
    final key = await OwnSenderKey.generate();
    final early = await key.encrypt(utf8.encode('before you joined'));
    final late = await early.next.encrypt(utf8.encode('after'));
    final record = SenderKeyRecord.empty.withDistribution(
      SenderKeyDistribution.parse(early.next.distribution())!,
    );
    final read = await record.decrypt(SenderKeyMessage.parse(late.ciphertext)!);
    expect(utf8.decode(read.plaintext), 'after');
    await expectLater(
      record.decrypt(SenderKeyMessage.parse(early.ciphertext)!),
      throwsA(
        isA<SignalDecryptException>().having(
          (e) => e.failure,
          'failure',
          DecryptFailure.beforeSenderKey,
        ),
      ),
    );
  });

  test('a key id over 31 bits survives the wire', () async {
    final fresh = (await OwnSenderKey.generate()).toJson();
    final key = await OwnSenderKey.fromJson(
      fresh.withFields({'keyId': 0xfffffffe}),
    );
    final record = SenderKeyRecord.empty.withDistribution(
      SenderKeyDistribution.parse(key.distribution())!,
    );
    final sent = await key.encrypt([1, 2, 3]);
    final read = await record.decrypt(SenderKeyMessage.parse(sent.ciphertext)!);
    expect(record.states.single.keyId, 0xfffffffe);
    expect(read.plaintext, [1, 2, 3]);
  });

  test('a saved key loads back where it was; a missing one is null', () async {
    final dir = await Directory.systemTemp.createTemp('own_sender_keys');
    addTearDown(() => dir.delete(recursive: true));
    final files = OwnSenderKeyFiles(Directory('${dir.path}/own_sender_keys'));
    final name = SenderKeyName.of(
      const UserAtServerJid('120363000000000000', JidServer.group),
      SignalAddress.of(DeviceJid('100000000000004', JidDomain.lid, 4))!,
    )!;
    expect(await files.load(name), isNull);

    final used = (await (await OwnSenderKey.generate()).encrypt([1])).next;
    await files.save(name, used);
    final loaded = (await files.load(name))!;
    expect(loaded.toJson(), used.toJson());
    expect(loaded.distribution(), used.distribution());
    final file = files.folder.listSync().whereType<File>().single;
    expect(file.statSync().mode & 0x1ff, 0x180); // rw-------
  });
}
