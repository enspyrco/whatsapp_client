// LinkedSession end to end against a fake server: the login, whatsmeow's
// post-login pre-key top-up and active mark, refills on the server's
// count notification, and the ways each can go wrong.
import 'dart:async';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';
import 'support/pair_success_fixture.dart';

Future<void> _never(Duration _) => Completer<void>().future;

LinkedAccount _account() => LinkedAccount(
  phoneNumberJid: DeviceJid('61400000000', JidDomain.whatsapp, 4),
  lid: DeviceJid('100000000000004', JidDomain.lid, 4),
  signedDeviceIdentity: ADVSignedDeviceIdentity()
    ..details = [1]
    ..accountSignatureKey = List.filled(32, 1)
    ..accountSignature = List.filled(64, 2)
    ..deviceSignature = List.filled(64, 3),
  platform: 'android',
);

String? _text(Node node, String attribute) =>
    switch (node.attributes[attribute]) {
      TextValue(:final text) => text,
      JidValue() || null => null,
    };

/// The server's result for the iq [request], with [children].
Node _result(Node request, [List<Node> children = const []]) => Node(
  'iq',
  attributes: {
    'from': const JidValue(serverJid),
    'id': TextValue(_text(request, 'id')!),
    'type': const TextValue('result'),
  },
  content: children.isEmpty ? null : ChildrenContent(children),
);

Node _count(int value) =>
    Node('count', attributes: {'value': TextValue('$value')});

Node _countNotification(int left) => Node(
  'notification',
  attributes: {
    'from': const JidValue(serverJid),
    'id': const TextValue('n-1'),
    'type': const TextValue('encrypt'),
  },
  content: ChildrenContent([_count(left)]),
);

/// The id a `<key>` carries, read back from its three bytes.
int _idOf(Node key) => switch (key.child('id')?.content) {
  BytesContent(:final bytes) => bytes[0] << 16 | bytes[1] << 8 | bytes[2],
  ChildrenContent() || ValueContent() || null => -1,
};

/// The pre-key ids in an upload iq's list.
List<int> _uploadedIds(Node upload) => [
  for (final key in upload.child('list')!.children) _idOf(key),
];

void main() {
  late FakeWhatsApp whatsApp;
  late DeviceCredentials credentials;
  late List<DeviceCredentials> saved;
  late StreamIterator<SessionEvent> events;
  LinkedSession? started;
  LinkedSession session() => started!;

  setUp(() async {
    whatsApp = FakeWhatsApp(await IdentityKeyPair.generate());
    credentials = DeviceCredentials(await fixtureKeys(), account: _account());
    saved = [];
  });

  tearDown(() async {
    if (started case final session?) {
      await session.close();
      await events.cancel();
    }
    started = null;
  });

  Future<SessionEvent> next() async {
    expect(await events.moveNext(), isTrue);
    return events.current;
  }

  /// Starts a session and returns the server side after the login it
  /// accepts.
  Future<ServerSide> start({
    Future<void> Function(DeviceCredentials)? save,
  }) async {
    final keys = credentials.keys;
    final starting = LinkedSession.start(
      credentials: credentials,
      save: save ?? (c) async => saved.add(c),
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
    );
    final server = await whatsApp.nextServer();
    started = await starting;
    events = StreamIterator(session().events);
    expect(server.payload.passive, isTrue);
    expect(server.payload.device, 4);
    await server.send(Node('success', attributes: {'t': const TextValue('1')}));
    expect(await next(), isA<LoggedIn>());
    return server;
  }

  Future<Node> expectIq(ServerSide server, String xmlns, String type) async {
    final node = await server.receive();
    expect(node.tag, 'iq');
    expect(_text(node, 'xmlns'), xmlns);
    expect(_text(node, 'type'), type);
    return node;
  }

  test(
    'a first login uploads 812 keys, saved first, then marks active',
    () async {
      final server = await start();
      final count = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(count, [_count(0)]));
      expect(
        await next(),
        isA<PreKeysCounted>()
            .having((e) => e.onServer, 'onServer', 0)
            .having((e) => e.heldHere, 'heldHere', 0),
      );

      final upload = await expectIq(server, 'encrypt', 'set');
      expect(_uploadedIds(upload), List.generate(812, (i) => i + 1));
      expect(saved, hasLength(1), reason: 'saved before the server saw them');
      final before = saved.single.oneTimePreKeys;
      expect(before.uploadedCount, 0);
      for (final key in upload.child('list')!.children) {
        expect(
          key.child('value')!.content,
          BytesContent(before[PreKeyId.parse(_idOf(key))!]!.publicKey),
          reason: 'the key uploaded is the key saved',
        );
      }

      await server.send(_result(upload));
      expect(
        await next(),
        isA<PreKeysUploaded>().having((e) => e.count, 'count', 812),
      );
      expect(saved.last.oneTimePreKeys.uploadedCount, 812);
      expect(session().credentials.oneTimePreKeys.uploadedCount, 812);

      final active = await expectIq(server, 'passive', 'set');
      expect(active.children.single.tag, 'active');
      await server.send(_result(active));
      expect(await next(), isA<MarkedActive>());
    },
  );

  test('a stocked server gets no upload, only the active mark', () async {
    final (held, batch) = await OneTimePreKeys.none().nextUpload(10);
    credentials = credentials.withOneTimePreKeys(
      held.uploadedThrough(batch.last.id),
    );
    final server = await start();
    final count = await expectIq(server, 'encrypt', 'get');
    await server.send(_result(count, [_count(10)]));
    expect(await next(), isA<PreKeysCounted>());
    await expectIq(server, 'passive', 'set');
    expect(saved, isEmpty);
  });

  // Only a device with nothing anywhere gets the first batch of 812; when
  // either side is short, an ordinary batch of 50 follows its last id.
  for (final (heldHere, onServer, firstId) in [
    (10, 2, 11),
    (10, 0, 11),
    (0, 30, 1),
  ]) {
    test('$heldHere held here and $onServer on the server: '
        'upload 50 from id $firstId', () async {
      final (held, batch) = await OneTimePreKeys.none().nextUpload(heldHere);
      if (batch.isNotEmpty) {
        credentials = credentials.withOneTimePreKeys(
          held.uploadedThrough(batch.last.id),
        );
      }
      final server = await start();
      final count = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(count, [_count(onServer)]));
      expect(await next(), isA<PreKeysCounted>());
      final upload = await expectIq(server, 'encrypt', 'set');
      expect(_uploadedIds(upload), List.generate(50, (i) => i + firstId));
    });
  }

  test(
    'a refused upload leaves the keys saved but not marked uploaded',
    () async {
      final server = await start();
      final count = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(count, [_count(0)]));
      await next();
      final upload = await expectIq(server, 'encrypt', 'set');
      await server.send(
        Node(
          'iq',
          attributes: {
            'from': const JidValue(serverJid),
            'id': TextValue(_text(upload, 'id')!),
            'type': const TextValue('error'),
          },
          content: ChildrenContent([
            Node('error', attributes: {'code': const TextValue('406')}),
          ]),
        ),
      );
      expect(
        await next(),
        isA<SessionTrouble>().having(
          (e) => e.doing,
          'doing',
          'uploading pre-keys',
        ),
      );
      expect(saved, hasLength(1));
      expect(session().credentials.oneTimePreKeys.uploadedCount, 0);
      await expectIq(server, 'passive', 'set');
    },
  );

  test('a low-count notification is acknowledged and refilled', () async {
    final (held, batch) = await OneTimePreKeys.none().nextUpload(10);
    credentials = credentials.withOneTimePreKeys(
      held.uploadedThrough(batch.last.id),
    );
    final server = await start();
    final count = await expectIq(server, 'encrypt', 'get');
    await server.send(_result(count, [_count(10)]));
    await next();
    final active = await expectIq(server, 'passive', 'set');
    await server.send(_result(active));
    await next();

    await server.send(_countNotification(4));
    final ack = await server.receive();
    expect(ack.tag, 'ack');
    expect(ack.attributes, {
      'class': const TextValue('notification'),
      'id': const TextValue('n-1'),
      'to': const JidValue(serverJid),
      'type': const TextValue('encrypt'),
    });
    expect(
      await next(),
      isA<PreKeysCounted>().having((e) => e.onServer, 'onServer', 4),
    );
    final upload = await expectIq(server, 'encrypt', 'set');
    expect(_uploadedIds(upload), hasLength(50));
  });

  test('a refused login ends the session', () async {
    final keys = credentials.keys;
    final starting = LinkedSession.start(
      credentials: credentials,
      save: (c) async => saved.add(c),
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
    );
    final server = await whatsApp.nextServer();
    started = await starting;
    events = StreamIterator(session().events);
    await server.send(
      Node('failure', attributes: {'reason': const TextValue('401')}),
    );
    expect(
      await next(),
      isA<LoginRefused>().having((e) => e.answer.reason, 'reason', '401'),
    );
    expect(await next(), isA<SessionEnded>());
    expect(await events.moveNext(), isFalse);
  });

  test('will not start without a linked account', () async {
    expect(
      LinkedSession.start(
        credentials: DeviceCredentials(credentials.keys),
        save: (_) async {},
      ),
      throwsArgumentError,
    );
  });

  test('a connection that ends fails the waiting request', () async {
    final server = await start();
    await expectIq(server, 'encrypt', 'get');
    await server.socket.close();
    expect(await next(), isA<SessionEnded>());
    expect(await events.moveNext(), isFalse);
  });
}
