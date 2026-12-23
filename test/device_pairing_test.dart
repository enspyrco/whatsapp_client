// linkDevice end to end against fake servers: QR codes, whatsmeow's
// pair-success, the 515 restart and the first login.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/crypto/xeddsa.dart';
import 'package:whatsapp_client/src/pairing/pairing_stanzas.dart';
import 'package:whatsapp_client/src/proto/waCompanionReg/WACompanionReg.pb.dart';
import 'package:whatsapp_client/src/registration/registration.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';
import 'support/pair_success_fixture.dart';

Node _pairDevice(List<String> refs) => Node(
  'iq',
  attributes: {
    'from': const JidValue(serverJid),
    'type': const TextValue('set'),
    'id': const TextValue('qr-1'),
  },
  content: ChildrenContent([
    Node(
      'pair-device',
      content: ChildrenContent([
        for (final ref in refs)
          Node('ref', content: BytesContent(utf8.encode(ref))),
      ]),
    ),
  ]),
);

Node _streamError(int code) =>
    Node('stream:error', attributes: {'code': TextValue('$code')});

/// A sleep that never ends, so codes rotate only when the test says.
Future<void> _never(Duration _) => Completer<void>().future;

void main() {
  late FakeWhatsApp whatsApp;
  late DeviceKeys keys;
  late List<DeviceCredentials> saved;

  setUp(() async {
    whatsApp = FakeWhatsApp(await IdentityKeyPair.generate());
    keys = await fixtureKeys();
    saved = [];
  });

  StreamIterator<PairingEvent> link({
    Future<void> Function(Duration) sleep = _never,
    Future<void> Function(DeviceCredentials)? save,
  }) => StreamIterator(
    linkDevice(
      keys: keys,
      save: save ?? (credentials) async => saved.add(credentials),
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: sleep,
    ),
  );

  Future<PairingEvent> next(StreamIterator<PairingEvent> events) async {
    expect(await events.moveNext(), isTrue, reason: 'the stream ended');
    return events.current;
  }

  /// Registers, asks for codes, and checks the first one is shown.
  Future<ServerSide> reachQrCode(StreamIterator<PairingEvent> events) async {
    final server = await whatsApp.nextServer();
    expect(server.payload.hasDevicePairingData(), isTrue);
    await server.send(_pairDevice(['2@first', '2@second']));
    expect(
      await server.receive(),
      acknowledgement(const IqId('qr-1')),
      reason: 'the pair-device iq is acknowledged',
    );
    final shown = await next(events);
    expect(shown, isA<QrCodeReady>());
    shown as QrCodeReady; // cast-ok: checked on the line above
    final noise = base64.encode((await keys.noiseKey.extractPublicKey()).bytes);
    expect(
      shown.code,
      'https://wa.me/settings/linked_devices#2@first,$noise,'
      '${base64.encode(keys.identity.publicKey)},'
      '${base64.encode(keys.advSecret)},9',
    );
    expect(shown.validFor, const Duration(seconds: 60));
    return server;
  }

  test('a scanned code links, saves, restarts and logs in', () async {
    final events = link();
    final server = await reachQrCode(events);

    await server.send(decodeBinaryNode(pairSuccessFixture));
    expect(await server.receiveBytes(), expectedReplyFixture);
    expect(saved, hasLength(1), reason: 'saved before the reply was sent');
    final account = saved.single.account!;
    expect(account.phoneNumberJid.user, '61400000000');
    expect(account.lid.device, 7);

    await server.send(_streamError(515));
    final login = await whatsApp.nextServer();
    expect(login.payload.hasDevicePairingData(), isFalse);
    expect(login.payload.username.toInt(), 61400000000);
    expect(login.payload.device, 7);
    expect(login.payload.passive, isTrue);
    expect(login.clientNoiseKey, server.clientNoiseKey);

    await login.send(Node('success', attributes: {'t': const TextValue('1')}));
    final linked = await next(events);
    expect(
      linked,
      isA<DeviceLinked>().having(
        (event) => event.account.phoneNumberJid.user,
        'phone number',
        '61400000000',
      ),
    );
    expect(await events.moveNext(), isFalse);
    expect(login.socket.closed, isTrue);
  });

  test('the phone is shown the name the device is linked with', () async {
    String nameSent(ServerSide server) =>
        DeviceProps.fromBuffer(server.payload.devicePairingData.deviceProps).os;

    Future<void> save(DeviceCredentials _) async {}

    linkDevice(
      keys: keys,
      save: save,
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
      nameOnPhone: 'intersyntactic (vf2)',
    );
    expect(nameSent(await whatsApp.nextServer()), 'intersyntactic (vf2)');

    linkDevice(
      keys: keys,
      save: save,
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
    );
    expect(nameSent(await whatsApp.nextServer()), 'intersyntactic');
  });

  test('no code is shown after the phone scans one', () async {
    final firstCodeTimer = Completer<void>();
    final events = link(sleep: (_) => firstCodeTimer.future);
    final server = await reachQrCode(events);
    await server.send(decodeBinaryNode(pairSuccessFixture));
    await server.receiveBytes();
    firstCodeTimer.complete();
    await server.send(_streamError(515));
    final login = await whatsApp.nextServer();
    await login.send(Node('success'));
    expect(await next(events), isA<DeviceLinked>());
  });

  test('codes rotate on their lifetimes, then pairing gives up', () async {
    final waits = <Duration>[];
    final events = link(sleep: (duration) async => waits.add(duration));
    final server = await reachQrCode(events);
    final second = await next(events);
    expect(
      second,
      isA<QrCodeReady>().having(
        (e) => e.validFor,
        'validFor',
        const Duration(seconds: 20),
      ),
    );
    expect(await next(events), isA<QrCodesExpired>());
    expect(await events.moveNext(), isFalse);
    expect(waits, [const Duration(seconds: 60), const Duration(seconds: 20)]);
    expect(server.socket.closed, isTrue);
    expect(saved, isEmpty);
  });

  test('a pair-success for other keys is refused and nothing saved', () async {
    keys = await fixtureKeys(advSecret: 0x71);
    final events = link();
    final server = await reachQrCode(events);
    await server.send(decodeBinaryNode(pairSuccessFixture));
    expect(
      await server.receive(),
      pairError(const IqId('pair-1'), PairingRefusal.hmacMismatch),
    );
    expect(
      await next(events),
      isA<PairingRefusedHere>().having(
        (e) => e.refusal,
        'refusal',
        PairingRefusal.hmacMismatch,
      ),
    );
    expect(await events.moveNext(), isFalse);
    expect(saved, isEmpty);
  });

  test('a connection that ends before a scan is reported', () async {
    final events = link();
    final server = await reachQrCode(events);
    await server.send(_streamError(440));
    expect(
      await next(events),
      isA<PairingConnectionLost>()
          .having((e) => e.account, 'account', isNull)
          .having(
            (e) => e.end,
            'end',
            isA<StreamErrorEnd>().having((e) => e.code, 'code', 440),
          ),
    );
    expect(await events.moveNext(), isFalse);
  });

  test(
    'a link with no 515 after it keeps the account in the failure',
    () async {
      final events = link();
      final server = await reachQrCode(events);
      await server.send(decodeBinaryNode(pairSuccessFixture));
      await server.receiveBytes();
      await server.send(_streamError(503));
      expect(
        await next(events),
        isA<PairingConnectionLost>().having(
          (e) => e.account,
          'account',
          isNotNull,
        ),
      );
      expect(saved, hasLength(1));
    },
  );

  test('a refused first login is reported', () async {
    final events = link();
    final server = await reachQrCode(events);
    await server.send(decodeBinaryNode(pairSuccessFixture));
    await server.receiveBytes();
    await server.send(_streamError(515));
    final login = await whatsApp.nextServer();
    await login.send(
      Node('failure', attributes: {'reason': const TextValue('401')}),
    );
    expect(
      await next(events),
      isA<FirstLoginRejected>().having((e) => e.answer.code, 'code', 401),
    );
    expect(await events.moveNext(), isFalse);
  });

  test('a failed save tells the server and ends the stream with it', () async {
    final events = link(
      save: (_) async => throw const FileSystemException('disk full'),
    );
    final server = await reachQrCode(events);
    await server.send(decodeBinaryNode(pairSuccessFixture));
    expect(
      await server.receive(),
      pairError(const IqId('pair-1'), PairingRefusal.malformed),
    );
    await expectLater(events.moveNext(), throwsA(isA<FileSystemException>()));
    expect(server.socket.closed, isTrue);
  });

  group('CredentialsFile', () {
    late Directory dir;
    setUp(() async => dir = await Directory.systemTemp.createTemp('creds'));
    tearDown(() => dir.delete(recursive: true));

    test('saves owner-only and reads back the same credentials', () async {
      final events = link();
      final server = await reachQrCode(events);
      await server.send(decodeBinaryNode(pairSuccessFixture));
      await server.receiveBytes();
      final credentials = saved.single;

      final store = CredentialsFile(File('${dir.path}/sub/device.json'));
      expect(await store.load(), isNull);
      await store.save(credentials);
      final mode = (await store.file.stat()).mode & 0x1ff;
      expect(mode.toRadixString(8), '600');
      final folderMode = (await store.file.parent.stat()).mode & 0x1ff;
      expect(folderMode.toRadixString(8), '700');
      expect(File('${store.file.path}.new').existsSync(), isFalse);

      final loaded = (await store.load())!;
      expect(
        jsonEncode(await loaded.toJson()),
        jsonEncode(await credentials.toJson()),
      );
      expect(loaded.keys.identity.publicKey, keys.identity.publicKey);
      expect(
        loginPayload(loaded.account!).writeToBuffer(),
        loginPayload(credentials.account!).writeToBuffer(),
      );
      await server.send(_streamError(440));
    });

    test('a folder that already exists keeps its mode', () async {
      await Process.run('chmod', ['755', dir.path]);
      final store = CredentialsFile(File('${dir.path}/device.json'));
      await store.save(DeviceCredentials(keys));
      expect(((await dir.stat()).mode & 0x1ff).toRadixString(8), '755');
    });

    test('a failed chmod of a new folder writes no secrets', () async {
      final store = CredentialsFile(
        File('${dir.path}/sub/device.json'),
        run: (_, _) async => ProcessResult(0, 1, '', 'nope'),
      );
      await expectLater(
        store.save(DeviceCredentials(keys)),
        throwsA(isA<FileSystemException>()),
      );
      expect(Directory('${dir.path}/sub').listSync(), isEmpty);
    });

    test('a failed chmod writes no secrets', () async {
      final store = CredentialsFile(
        File('${dir.path}/device.json'),
        run: (_, _) async => ProcessResult(0, 1, '', 'nope'),
      );
      await expectLater(
        store.save(DeviceCredentials(keys)),
        throwsA(isA<FileSystemException>()),
      );
      expect(dir.listSync(), isEmpty);
    });
  });
}
