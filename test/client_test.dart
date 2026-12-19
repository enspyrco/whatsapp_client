// Client end to end against a fake server: the login, whatsmeow's
// post-login pre-key top-up and active mark, refills on the server's
// count notification, and the ways each can go wrong.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/connection/connection.dart';
import 'package:whatsapp_client/src/crypto/xeddsa.dart';
import 'package:whatsapp_client/src/pairing/pairing_stanzas.dart';
import 'package:whatsapp_client/src/proto/waAdv/WAAdv.pb.dart';
import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:whatsapp_client/src/client/part_decryption.dart';
import 'package:whatsapp_client/src/client/pre_key_bundle_stanzas.dart';
import 'package:whatsapp_client/src/signal/key_agreement.dart';
import 'package:whatsapp_client/src/signal/one_time_pre_keys.dart';
import 'package:whatsapp_client/src/signal/ratchet_keys.dart';
import 'package:whatsapp_client/src/signal/sender_keys.dart';
import 'package:whatsapp_client/src/signal/signal_address.dart';
import 'package:whatsapp_client/src/signal/signal_decrypter.dart';
import 'package:whatsapp_client/src/signal/signal_session.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';
import 'support/own_sender_keys_in_memory.dart';
import 'support/pair_success_fixture.dart';
import 'support/pre_key_stores.dart';
import 'support/sender_key_sender.dart';

Future<void> _never(Duration _) => Completer<void>().future;

Account _account() => Account(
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
  late StreamIterator<ClientEvent> events;
  Client? started;
  Client client() => started!;

  setUp(() async {
    whatsApp = FakeWhatsApp(await IdentityKeyPair.generate());
    credentials = DeviceCredentials(await fixtureKeys(), account: _account());
    saved = [];
  });

  tearDown(() async {
    if (started case final client?) {
      await client.close();
      await events.cancel();
    }
    started = null;
  });

  Future<ClientEvent> next() async {
    expect(await events.moveNext(), isTrue);
    return events.current;
  }

  /// Starts a client and returns the server side after the login it
  /// accepts.
  Future<ServerSide> start({
    Future<void> Function(DeviceCredentials)? save,
    MessageReceiver? receiver,
    PartDecrypter? decrypt,
    Future<void> Function(Duration)? sleep,
    DateTime Function()? clock,
    bool reconnect = false,
    Future<void> Function()? beforeOpening,
  }) async {
    final keys = credentials.keys;
    final starting = Client.start(
      credentials: credentials,
      save: save ?? (c) async => saved.add(c),
      receiver: receiver,
      decrypt: decrypt,
      open: (payload) async {
        await beforeOpening?.call();
        return whatsApp.open(keys.noiseKey, payload);
      },
      sleep: sleep ?? _never,
      clock: clock ?? DateTime.now,
      reconnect: reconnect,
    );
    final server = await whatsApp.nextServer();
    started = await starting;
    events = StreamIterator(client().events);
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
      expect(client().credentials.oneTimePreKeys.uploadedCount, 812);

      final active = await expectIq(server, 'passive', 'set');
      expect(active.children.single.tag, 'active');
      await server.send(_result(active));
      expect(await next(), isA<MarkedActive>());
    },
  );

  group('looking up users', () {
    const phone = UserAtServerJid('61400000001', JidServer.user);

    /// Starts a stocked client and lets the post-login iqs through.
    Future<ServerSide> loggedIn() async {
      credentials = credentials.withOneTimePreKeys(await uploadedKeys(10));
      final server = await start();
      final count = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(count, [_count(10)]));
      expect(await next(), isA<PreKeysCounted>());
      final active = await expectIq(server, 'passive', 'set');
      await server.send(_result(active));
      return server;
    }

    test('sends a usync and reads the users in its reply', () async {
      final server = await loggedIn();
      final lookup = client().lookUpUsers(UserSyncLookup.devices, [phone]);
      final request = await expectIq(server, 'usync', 'get');
      final usync = request.child('usync')!;
      // whatsmeow draws the sid from the iq id counter just before the id.
      final id = _text(request, 'id')!;
      final counter = int.parse(id.split('-').last);
      expect(
        _text(usync, 'sid'),
        id.replaceFirst(RegExp(r'\d+$'), '${counter - 1}'),
      );
      expect(
        usync.child('list')!.children.single.attributes['jid'],
        const JidValue(phone),
      );
      await server.send(
        _result(request, [
          Node(
            'usync',
            content: ChildrenContent([
              Node(
                'list',
                content: ChildrenContent([
                  Node(
                    'user',
                    attributes: const {'jid': JidValue(phone)},
                    content: ChildrenContent([
                      Node(
                        'devices',
                        content: ChildrenContent([
                          Node(
                            'device-list',
                            content: ChildrenContent([
                              Node(
                                'device',
                                attributes: {'id': const TextValue('0')},
                              ),
                              Node(
                                'device',
                                attributes: {'id': const TextValue('4')},
                              ),
                            ]),
                          ),
                        ]),
                      ),
                    ]),
                  ),
                ]),
              ),
            ]),
          ),
        ]),
      );
      final [user] = await lookup;
      expect(user.user, phone);
      expect(user.devices, [
        DeviceJid(phone.user, JidDomain.whatsapp, 0),
        DeviceJid(phone.user, JidDomain.whatsapp, 4),
      ]);
    });

    test('a reply with no user list is refused', () async {
      final server = await loggedIn();
      final lookup = client().lookUpUsers(UserSyncLookup.devices, [phone]);
      final request = await expectIq(server, 'usync', 'get');
      await server.send(_result(request));
      await expectLater(lookup, throwsA(isA<InfoQueryError>()));
    });

    group('lookUpGroupMembers', () {
      const group = UserAtServerJid('120363000000000000', JidServer.group);

      test('asks the group itself and reads who is in it', () async {
        final server = await loggedIn();
        final lookup = client().lookUpGroupMembers(group);
        final request = await expectIq(server, 'w:g2', 'get');
        expect(request.attributes['to'], const JidValue(group));
        expect(request.children, [
          Node(
            'query',
            attributes: const {'request': TextValue('interactive')},
          ),
        ]);
        const member = UserAtServerJid('100000000000009', JidServer.lid);
        await server.send(
          _result(request, [
            Node(
              'group',
              attributes: const {'addressing_mode': TextValue('lid')},
              content: ChildrenContent([
                Node(
                  'participant',
                  attributes: const {'jid': JidValue(member)},
                ),
              ]),
            ),
          ]),
        );
        final answer = await lookup;
        expect(answer.addressing, GroupAddressing.lid);
        expect(answer.members, [(user: member, lid: member)]);
      });

      test('a reply with no group is refused', () async {
        final server = await loggedIn();
        final lookup = client().lookUpGroupMembers(group);
        final request = await expectIq(server, 'w:g2', 'get');
        await server.send(_result(request));
        await expectLater(lookup, throwsA(isA<InfoQueryError>()));
      });

      test('only a group can be asked about', () async {
        await loggedIn();
        await expectLater(
          client().lookUpGroupMembers(phone),
          throwsArgumentError,
        );
      });
    });

    test('fetches bundles with an encrypt get and reads the reply', () async {
      final server = await loggedIn();
      final device = DeviceJid(phone.user, JidDomain.whatsapp, 4);
      final fetch = client().fetchPreKeyBundles([device]);
      final request = await expectIq(server, 'encrypt', 'get');
      expect(
        request.child('key')!.children.single.attributes['jid'],
        JidValue(device),
      );
      await server.send(
        _result(request, [
          Node(
            'list',
            content: ChildrenContent([
              Node(
                'user',
                attributes: {'jid': JidValue(device)},
                content: ChildrenContent([Node('error')]),
              ),
            ]),
          ),
        ]),
      );
      final [fetched] = await fetch;
      expect(
        fetched,
        isA<PreKeyBundleRefused>().having(
          (r) => r.problem,
          'problem',
          PreKeyBundleProblem.serverError,
        ),
      );
    });

    test('a bundle reply with no list is refused', () async {
      final server = await loggedIn();
      final fetch = client().fetchPreKeyBundles([
        DeviceJid(phone.user, JidDomain.whatsapp, 4),
      ]);
      final request = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(request));
      await expectLater(fetch, throwsA(isA<InfoQueryError>()));
    });
  });

  test('a stocked server gets no upload, only the active mark', () async {
    credentials = credentials.withOneTimePreKeys(await uploadedKeys(10));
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
      credentials = credentials.withOneTimePreKeys(
        await uploadedKeys(heldHere),
      );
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
        isA<ClientTrouble>().having(
          (e) => e.doing,
          'doing',
          'uploading pre-keys',
        ),
      );
      expect(saved, hasLength(1));
      expect(client().credentials.oneTimePreKeys.uploadedCount, 0);
      await expectIq(server, 'passive', 'set');
    },
  );

  test('with every pre-key id held, nothing is uploaded, the trouble is '
      'reported, and the device is still marked active', () async {
    credentials = credentials.withOneTimePreKeys(
      await withUploaded(OneTimePreKeys.none(lastId: 3), 3),
    );
    final server = await start();
    final count = await expectIq(server, 'encrypt', 'get');
    await server.send(_result(count, [_count(0)]));
    expect(await next(), isA<PreKeysCounted>());
    expect(
      await next(),
      isA<ClientTrouble>()
          .having((e) => e.doing, 'doing', 'uploading pre-keys')
          .having((e) => e.error, 'error', isA<PreKeyIdsFull>()),
    );
    final active = await expectIq(server, 'passive', 'set');
    await server.send(_result(active));
    expect(await next(), isA<MarkedActive>());
    expect(saved, isEmpty);
  });

  test('a low-count notification is acknowledged and refilled', () async {
    credentials = credentials.withOneTimePreKeys(await uploadedKeys(10));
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

  test(
    'the client ends only once work already on its strand is done',
    () async {
      final saving = Completer<void>();
      final release = Completer<void>();
      final server = await start(
        save: (c) async {
          saved.add(c);
          if (!saving.isCompleted) saving.complete();
          await release.future;
        },
      );
      final count = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(count, [_count(0)]));
      expect(await next(), isA<PreKeysCounted>());
      await saving.future;
      await server.socket.close();

      var ended = false;
      final ending = () async {
        while (await next() is! ClientEnded) {}
        ended = true;
      }();
      await Future<void>.delayed(const Duration(milliseconds: 300));
      expect(ended, isFalse, reason: 'the upload is still saving its keys');

      release.complete();
      await ending;
    },
  );

  test('a refused login ends the client', () async {
    final keys = credentials.keys;
    final starting = Client.start(
      credentials: credentials,
      save: (c) async => saved.add(c),
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
    );
    final server = await whatsApp.nextServer();
    started = await starting;
    events = StreamIterator(client().events);
    await server.send(
      Node('failure', attributes: {'reason': const TextValue('401')}),
    );
    expect(
      await next(),
      isA<LoginRefused>().having((e) => e.answer.code, 'code', 401),
    );
    expect(await next(), isA<ClientEnded>());
    expect(await events.moveNext(), isFalse);
  });

  test('will not start without a linked account', () async {
    expect(
      Client.start(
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
    expect(await next(), isA<ClientEnded>());
    expect(await events.moveNext(), isFalse);
  });

  group('with reconnecting on', () {
    const unreachable = SocketException('no route to host');
    late List<Duration> waits;
    late List<Completer<void>> pingWaits;
    late int failuresLeft;
    late DateTime now;

    setUp(() {
      waits = [];
      pingWaits = [];
      failuresLeft = 0;
      now = DateTime.utc(2026, 12, 16);
    });

    /// Each wait between pings joins [pingWaits], for the test to end; the
    /// waits before reconnecting are noted in [waits] and take no time.
    Future<void> sleep(Duration duration) async {
      if (duration >= const Duration(seconds: 20)) {
        final wait = Completer<void>();
        pingWaits.add(wait);
        await wait.future;
      } else {
        waits.add(duration);
      }
    }

    Future<ServerSide> startReconnecting({
      bool reconnect = true,
      Future<void> Function(Duration)? sleeping,
      Future<void> Function()? beforeOpening,
    }) => start(
      reconnect: reconnect,
      sleep: sleeping ?? sleep,
      clock: () => now,
      beforeOpening:
          beforeOpening ??
          () async {
            if (failuresLeft == 0) return;
            failuresLeft--;
            throw unreachable;
          },
    );

    /// The server side of the next connection, with its login accepted.
    Future<ServerSide> loggedInAgain() async {
      final server = await whatsApp.nextServer();
      await server.send(
        Node('success', attributes: {'t': const TextValue('1')}),
      );
      expect(await next(), isA<LoggedIn>());
      return server;
    }

    Matcher lostWith(Matcher end) =>
        isA<ConnectionLost>().having((e) => e.end, 'end', end);

    test('a dropped connection is replaced, and requests go out on the new '
        'one', () async {
      final first = await startReconnecting();
      await expectIq(first, 'encrypt', 'get');
      first.socket.toClient.addError(const SocketException('reset'));
      expect(await next(), lostWith(isA<SocketFailedEnd>()));
      final second = await loggedInAgain();
      final count = await expectIq(second, 'encrypt', 'get');
      await second.send(_result(count, [_count(50)]));
      expect(await next(), isA<PreKeysCounted>());
      expect(waits, [Duration.zero]);
    });

    test('each failure waits two seconds longer, and a connection that lasts '
        'a minute starts the count again', () async {
      final first = await startReconnecting();
      failuresLeft = 3;
      await first.socket.close();
      expect(await next(), isA<ConnectionLost>());
      for (var i = 0; i < 3; i++) {
        expect(
          await next(),
          isA<ReconnectFailed>().having((e) => e.error, 'error', unreachable),
        );
      }
      final second = await loggedInAgain();
      expect([for (final wait in waits) wait.inSeconds], [0, 2, 4, 6]);

      waits.clear();
      now = now.add(steadyConnectionAge);
      await second.socket.close();
      expect(await next(), isA<ConnectionLost>());
      await loggedInAgain();
      expect(waits, [Duration.zero]);
    });

    test('a login accepted and dropped within a minute, every time, waits '
        'two seconds longer each time', () async {
      var server = await startReconnecting();
      for (var i = 0; i < 4; i++) {
        now = now.add(steadyConnectionAge - const Duration(seconds: 1));
        await server.socket.close();
        expect(await next(), isA<ConnectionLost>());
        server = await loggedInAgain();
      }
      expect([for (final wait in waits) wait.inSeconds], [0, 2, 4, 6]);
    });

    test('time spent failing to log in does not count as a connection that '
        'lasted', () async {
      final first = await startReconnecting();
      await first.socket.close();
      expect(await next(), isA<ConnectionLost>());
      final second = await whatsApp.nextServer();
      now = now.add(steadyConnectionAge);
      await second.send(
        Node('failure', attributes: {'reason': const TextValue('503')}),
      );
      expect(await next(), isA<LoginRefused>());
      expect(await next(), isA<ConnectionLost>());
      await loggedInAgain();
      expect([for (final wait in waits) wait.inSeconds], [0, 2]);
    });

    for (final (code, conflict, end) in [
      ('440', 'replaced', isA<StreamReplacedEnd>()),
      ('401', 'device_removed', isA<DeviceRemovedEnd>()),
    ]) {
      test('a stream error of $conflict ends the client', () async {
        final server = await startReconnecting();
        await server.send(
          Node(
            'stream:error',
            attributes: {'code': TextValue(code)},
            content: ChildrenContent([
              Node('conflict', attributes: {'type': TextValue(conflict)}),
            ]),
          ),
        );
        expect(
          await next(),
          isA<ClientEnded>().having((e) => e.end, 'end', end),
        );
        expect(waits, isEmpty);
      });
    }

    test('a server restart (503) is reconnected after', () async {
      final server = await startReconnecting();
      await server.send(
        Node('stream:error', attributes: {'code': const TextValue('503')}),
      );
      expect(await next(), lostWith(isA<StreamErrorEnd>()));
      await loggedInAgain();
    });

    for (final (reason, again) in [
      (401, false),
      (402, false),
      (405, false),
      (999, false),
      (500, true),
      (503, true),
    ]) {
      test('a login refused with $reason is '
          '${again ? 'tried again' : 'the end'}', () async {
        final first = await startReconnecting();
        await first.socket.close();
        expect(await next(), isA<ConnectionLost>());
        final second = await whatsApp.nextServer();
        await second.send(
          Node('failure', attributes: {'reason': TextValue('$reason')}),
        );
        expect(await next(), isA<LoginRefused>());
        if (again) {
          expect(await next(), isA<ConnectionLost>());
          await loggedInAgain();
          expect([for (final wait in waits) wait.inSeconds], [0, 2]);
        } else {
          expect(await next(), isA<ClientEnded>());
        }
      });
    }

    test('closing while waiting to reconnect ends the client', () async {
      final waiting = Completer<void>();
      final server = await startReconnecting(
        sleeping: (duration) {
          if (duration == Duration.zero) waiting.complete();
          return _never(duration);
        },
      );
      await server.socket.close();
      expect(await next(), isA<ConnectionLost>());
      await waiting.future;
      await client().close();
      expect(await next(), isA<ClientEnded>());
    });

    test('closing while connecting ends the client, and the connection that '
        'opens late is closed', () async {
      final opening = Completer<void>();
      final release = Completer<void>();
      var opened = 0;
      final server = await startReconnecting(
        beforeOpening: () async {
          if (opened++ == 0) return;
          opening.complete();
          await release.future;
        },
      );
      await server.socket.close();
      expect(await next(), isA<ConnectionLost>());
      await opening.future;
      await client().close();
      expect(await next(), isA<ClientEnded>());
      release.complete();
      final late = await whatsApp.nextServer();
      await pumpEventQueue();
      expect(late.socket.closed, isTrue);
    });

    test('pings unanswered for over three minutes are a drop', () async {
      final server = await startReconnecting();
      await expectIq(server, 'encrypt', 'get');
      now = now.add(const Duration(minutes: 5));
      pingWaits.last.complete();
      await server.send(_result(await expectIq(server, 'w:p', 'get')));
      await pumpEventQueue();
      expect(server.socket.closed, isFalse, reason: 'the ping was answered');

      now = now.add(longestWithoutPingAnswer + const Duration(seconds: 1));
      pingWaits.last.complete();
      await expectIq(server, 'w:p', 'get');
      expect(
        await next(),
        isA<ClientTrouble>().having(
          (e) => e.error,
          'error',
          isA<InfoQueryTimedOut>(),
        ),
      );
      expect(await next(), lostWith(isA<PingsUnansweredEnd>()));
      await loggedInAgain();
    });

    test('a ping the server refuses still counts as answered', () async {
      final server = await startReconnecting();
      await expectIq(server, 'encrypt', 'get');
      now = now.add(const Duration(minutes: 5));
      pingWaits.last.complete();
      final ping = await expectIq(server, 'w:p', 'get');
      await server.send(
        Node(
          'iq',
          attributes: {
            'id': ping.attributes['id']!,
            'type': const TextValue('error'),
          },
        ),
      );
      expect(
        await next(),
        isA<ClientTrouble>().having(
          (e) => e.error,
          'error',
          isA<InfoQueryError>(),
        ),
      );
      await pumpEventQueue();
      expect(server.socket.closed, isFalse);
    });

    test('after a drop the old connection\'s pings stop', () async {
      final first = await startReconnecting();
      await first.socket.close();
      expect(await next(), isA<ConnectionLost>());
      final second = await loggedInAgain();
      await expectIq(second, 'encrypt', 'get');
      final [old, current] = pingWaits;
      old.complete();
      await pumpEventQueue();
      client().lookUpUsers(UserSyncLookup.devices, [
        const UserAtServerJid('61400000001', JidServer.user),
      ]).ignore();
      await expectIq(second, 'usync', 'get'); // and no ping before it
      current.complete();
      await expectIq(second, 'w:p', 'get');
    });

    test('a request waiting when the connection drops fails then', () async {
      final server = await startReconnecting();
      await expectIq(server, 'encrypt', 'get');
      final lookup = client().lookUpUsers(UserSyncLookup.devices, [
        const UserAtServerJid('61400000001', JidServer.user),
      ]);
      final failed = expectLater(lookup, throwsA(isA<InfoQueryUnanswered>()));
      await expectIq(server, 'usync', 'get');
      await server.socket.close();
      expect(await next(), isA<ConnectionLost>());
      await failed.timeout(const Duration(seconds: 5));
    });

    test(
      'work already on the strand is done before connecting again',
      () async {
        final saving = Completer<void>();
        final release = Completer<void>();
        var opened = 0;
        final server = await start(
          reconnect: true,
          sleep: sleep,
          beforeOpening: () async => opened++,
          save: (c) async {
            saving.complete();
            await release.future;
          },
        );
        final count = await expectIq(server, 'encrypt', 'get');
        await server.send(_result(count, [_count(0)]));
        expect(await next(), isA<PreKeysCounted>());
        await saving.future;
        await server.socket.close();
        expect(await next(), isA<ConnectionLost>());
        await pumpEventQueue();
        expect(opened, 1, reason: 'the upload is still saving its keys');
        release.complete();
        await loggedInAgain();
        expect(opened, 2);
      },
    );

    test('given keys are not retired on a new connection before its own '
        'offline marker', () async {
      final (held, given) = await giveKey(credentials.oneTimePreKeys, now);
      credentials = credentials.withOneTimePreKeys(held);
      final marker = Node(
        'ib',
        content: ChildrenContent([
          Node('offline', attributes: {'count': const TextValue('0')}),
        ]),
      );
      final first = await startReconnecting();
      await first.send(marker);
      expect(await next(), isA<OfflineQueueSent>());
      await first.socket.close();
      expect(await next(), isA<ConnectionLost>());

      final second = await loggedInAgain();
      await expectIq(second, 'encrypt', 'get');
      now = now.add(givenKeyLife);
      pingWaits.last.complete();
      await second.send(_result(await expectIq(second, 'w:p', 'get')));
      await pumpEventQueue();
      expect(client().credentials.oneTimePreKeys[given.id], isNotNull);
      await second.send(marker);
      expect(await next(), isA<OfflineQueueSent>());
      expect(await next(), isA<GivenPreKeysRetired>());
    });
  });

  test(
    'with reconnecting off, unanswered pings leave the connection be',
    () async {
      // Each look at this clock is four minutes after the one before, so even
      // an answered ping looks long unanswered.
      var now = DateTime.utc(2026, 12, 16);
      final pingWaits = <Completer<void>>[];
      final server = await start(
        clock: () => now = now.add(const Duration(minutes: 4)),
        sleep: (_) {
          pingWaits.add(Completer<void>());
          return pingWaits.last.future;
        },
      );
      await expectIq(server, 'encrypt', 'get');
      pingWaits.last.complete();
      await server.send(_result(await expectIq(server, 'w:p', 'get')));
      await pumpEventQueue();
      expect(server.socket.closed, isFalse);
    },
  );

  test('with reconnecting off, a drop ends the client', () async {
    var opened = 0;
    final server = await start(beforeOpening: () async => opened++);
    await server.socket.close();
    expect(await next(), isA<ClientEnded>());
    expect(opened, 1);
  });

  group('receiving', () {
    late List<String> log;
    late List<ReceivedMessage> delivered;
    late _Sessions sessions;
    late _SenderKeys senderKeys;
    late MessageReceiver receiver;

    /// What a [_Fake.senderKey] part carries.
    var distribution = <int>[];

    setUp(() async {
      log = [];
      delivered = [];
      sessions = _Sessions(log);
      senderKeys = _SenderKeys(log);
      credentials = credentials.withOneTimePreKeys(await uploadedKeys(10));
      receiver = (
        sessions: sessions,
        senderKeys: senderKeys,
        ownSenderKeys: OwnSenderKeysInMemory([]),
        deliver: (message) async {
          log.add('deliver ${message.id}/${message.part}');
          delivered.add(message);
        },
      );
    });

    Future<ServerSide> startReceiving({
      MessageReceiver? using,
      Future<void> Function(Duration)? sleep,
      DateTime Function()? clock,
    }) => start(
      save: (c) async {
        log.add('credentials');
        saved.add(c);
      },
      receiver: using ?? receiver,
      decrypt: (session, part) => _fakeDecrypt(session, part, distribution),
      sleep: sleep,
      clock: clock,
    );

    /// The next stanza the client sends that is not an iq: the post-login
    /// iqs go unanswered here.
    Future<Node> nextSent(ServerSide server) async {
      while (true) {
        final node = await server.receive();
        if (node.tag != 'iq') return node;
      }
    }

    Future<void> expectReceiptFor(ServerSide server, String id) async {
      final receipt = await nextSent(server);
      expect(receipt.tag, 'receipt');
      expect(_text(receipt, 'id'), id);
    }

    test('a message from our phone is handed over, kept, then receipted '
        'as sender', () async {
      final server = await startReceiving();
      await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
      expect(
        await next(),
        isA<OneTimePreKeyUsed>()
            .having((e) => e.id.value, 'id', 'm1')
            .having((e) => e.preKey, 'preKey', PreKeyId.parse(7)),
      );
      expect(
        await next(),
        isA<MessageReceipted>()
            .having((e) => e.id.value, 'id', 'm1')
            .having((e) => e.kinds, 'kinds', [EncryptionKind.preKeyMessage])
            .having((e) => e.parts, 'parts', 1)
            .having((e) => e.again, 'again', 0),
      );
      expect(log, [
        'deliver m1/0',
        'session 100000000000004_1.0',
        'credentials',
      ]);
      expect(saved.last.oneTimePreKeys[PreKeyId.parse(7)!], isNull);
      expect(saved.last.oneTimePreKeys[PreKeyId.parse(6)!], isNotNull);
      final [message] = delivered;
      expect(message.fromThisAccount, isTrue);
      expect(message.sender, _ownPhone);
      expect(
        message.content,
        isA<E2EContent>().having(
          (c) => c.message.conversation,
          'conversation',
          'hi',
        ),
      );

      final receipt = await nextSent(server);
      expect(receipt.tag, 'receipt');
      expect(_text(receipt, 'id'), 'm1');
      expect(receipt.attributes['to'], JidValue(_ownPhone));
      expect(_text(receipt, 'type'), 'sender');
    });

    test('a session started over one with another identity key is '
        'trusted and reported', () async {
      final address = SignalAddress.of(_ownPhone)!;
      sessions._held[address] = await _sessionTrusting(
        Uint8List(32)..fillRange(0, 32, 1),
      );
      final server = await startReceiving();
      await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
      expect(
        await next(),
        isA<IdentityChanged>().having((e) => e.device, 'device', _ownPhone),
      );
      expect(await next(), isA<OneTimePreKeyUsed>());
      expect(await next(), isA<MessageReceipted>());
      expect(sessions._held[address]!.current.remoteIdentity, Uint8List(32));
    });

    test('a session with the same identity key reports no change', () async {
      sessions._held[SignalAddress.of(_ownPhone)!] = await _sessionTrusting(
        Uint8List(32),
      );
      final server = await startReceiving();
      await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
      expect(await next(), isA<OneTimePreKeyUsed>());
      expect(await next(), isA<MessageReceipted>());
    });

    test('a protocol message between our devices gets the peer receipt '
        'first', () async {
      final server = await startReceiving();
      await server.send(
        _message('m2', _ownPhone, [_Fake.protocol], peer: true),
      );
      expect(await next(), isA<MessageReceipted>());
      final peerReceipt = await nextSent(server);
      expect(_text(peerReceipt, 'type'), 'peer_msg');
      expect(
        peerReceipt.attributes['to'],
        const JidValue(UserAtServerJid('61400000000', JidServer.user)),
      );
      final receipt = await nextSent(server);
      expect(_text(receipt, 'type'), 'sender');
      expect(log, ['deliver m2/0', 'session 100000000000004_1.0']);
    });

    test('a message from someone else is receipted inactive', () async {
      final server = await startReceiving();
      await server.send(_message('m3', _friend, [_Fake.protocol]));
      expect(await next(), isA<MessageReceipted>());
      final receipt = await nextSent(server);
      expect(_text(receipt, 'type'), 'inactive');
      expect(receipt.attributes['to'], JidValue(_friend));
      expect(delivered.single.fromThisAccount, isFalse);
    });

    test('a message already handed over is receipted, not handed over '
        'again', () async {
      final server = await startReceiving();
      await server.send(_message('m4', _ownPhone, [_Fake.duplicate]));
      expect(
        await next(),
        isA<MessageReceipted>()
            .having((e) => e.kinds, 'kinds', [EncryptionKind.message])
            .having((e) => e.parts, 'parts', 0)
            .having((e) => e.again, 'again', 1),
      );
      expect(log, isEmpty);
      await expectReceiptFor(server, 'm4');
    });

    group('a message that will not decrypt', () {
      TypeMatcher<RetryReceiptSent> retried(String id, int tries) =>
          isA<RetryReceiptSent>()
              .having((e) => e.id.value, 'id', id)
              .having((e) => e.tries, 'tries', tries);

      /// The retry receipt and the ack after it, checked to be those.
      Future<Node> retryAndAck(ServerSide server, String id) async {
        final receipt = await nextSent(server);
        expect(receipt.tag, 'receipt');
        expect(_text(receipt, 'type'), 'retry');
        expect(_text(receipt, 'id'), id);
        final ack = await nextSent(server);
        expect(ack.tag, 'ack');
        expect(_text(ack, 'class'), 'message');
        expect(_text(ack, 'id'), id);
        expect(ack.attributes.containsKey('type'), isFalse);
        return receipt;
      }

      test('gets a retry receipt, then an ack, keeping nothing', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(
          await next(),
          retried('m5', 1)
              .having((e) => e.withKeys, 'withKeys', isFalse)
              .having((e) => e.error.failure, 'failure', DecryptFailure.badMac),
        );
        final receipt = await retryAndAck(server, 'm5');
        expect(receipt.attributes['to'], JidValue(_ownPhone));
        expect(receipt.attributes.containsKey('category'), isFalse);
        final retry = receipt.child('retry')!;
        expect(_text(retry, 'count'), '1');
        expect(_text(retry, 'id'), 'm5');
        expect(_text(retry, 't'), '1795442775');
        expect(_text(retry, 'v'), '1');
        final registration = ByteData(4)
          ..setUint32(0, credentials.keys.registrationId);
        expect(
          receipt.child('registration')?.content,
          BytesContent(registration.buffer.asUint8List()),
        );
        expect(receipt.child('keys'), isNull);
        expect(log, isEmpty);
        expect(saved, isEmpty);
      });

      test('the second try carries a pre-key given to the sender alone, '
          'saved before it goes out', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.badMac], copy: 1));
        expect(
          await next(),
          retried('m5', 2).having((e) => e.withKeys, 'withKeys', isTrue),
        );
        final receipt = await retryAndAck(server, 'm5');
        expect(_text(receipt.child('retry')!, 'count'), '2');
        final keys = receipt.child('keys')!;
        expect(keys.child('type')?.content, BytesContent([5]));
        expect(
          keys.child('identity')?.content,
          BytesContent(credentials.keys.identity.publicKey),
        );
        final given = PreKeyId.parse(11)!;
        expect(
          keys.child('key')?.child('id')?.content,
          BytesContent(given.wire),
        );
        final held = saved.single.oneTimePreKeys;
        expect(
          keys.child('key')?.child('value')?.content,
          BytesContent(held[given]!.publicKey),
        );
        expect(keys.child('skey')?.child('signature'), isNotNull);
        expect(
          keys.child('device-identity')?.content,
          BytesContent(_account().signedDeviceIdentity.writeToBuffer()),
        );
        expect(await nextFreshId(held), PreKeyId.parse(12), reason: 'not 11');
      });

      test('a resend picks up the count it carries', () async {
        final server = await startReceiving();
        await server.send(
          _message('m5', _ownPhone, [_Fake.badMac], retryCount: 2),
        );
        expect(
          await next(),
          retried('m5', 3).having((e) => e.withKeys, 'withKeys', isTrue),
        );
      });

      test(
        'a resend that also carries a device identity keeps its count',
        () async {
          final server = await startReceiving();
          final resend = _message('m5', _ownPhone, [
            _Fake.badMac,
          ], retryCount: 2);
          await server.send(
            Node(
              'message',
              attributes: resend.attributes,
              content: ChildrenContent([
                ...resend.children,
                Node('device-identity', content: BytesContent([1])),
              ]),
            ),
          );
          expect(await next(), retried('m5', 3));
        },
      );

      test('the count a copy carries is trusted only on its first sight '
          'here, as whatsmeow trusts it', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(
          _message('m5', _ownPhone, [_Fake.badMac], retryCount: 3, copy: 1),
        );
        expect(await next(), retried('m5', 2));
      });

      test('tries are counted by message id alone, as whatsmeow counts '
          'them', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _friend, [_Fake.badMac]));
        expect(await next(), retried('m5', 2));
      });

      test('the pre-key is saved before the receipt goes out', () async {
        final saving = Completer<void>();
        final release = Completer<void>();
        final server = await start(
          save: (c) async {
            saved.add(c);
            saving.complete();
            await release.future;
          },
          receiver: receiver,
          decrypt: (session, part) => _fakeDecrypt(session, part, distribution),
        );
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.badMac], copy: 1));
        await saving.future;
        var arrived = false;
        final pending = nextSent(server)..then((_) => arrived = true);
        await Future<void>.delayed(const Duration(milliseconds: 300));
        expect(
          arrived,
          isFalse,
          reason: 'nothing may go out while the pre-key is unsaved',
        );
        release.complete();
        final receipt = await pending;
        expect(_text(receipt, 'type'), 'retry');
        expect(receipt.child('keys'), isNotNull);
        expect(await next(), retried('m5', 2));
      });

      test('a pre-key given out while an upload waits on the server is '
          'kept, and its id is not reused', () async {
        final server = await startReceiving();
        final count = await expectIq(server, 'encrypt', 'get');
        await server.send(_result(count, [_count(0)]));
        expect(await next(), isA<PreKeysCounted>());
        final upload = await expectIq(server, 'encrypt', 'set');
        expect(_uploadedIds(upload).last, 60);

        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.badMac], copy: 1));
        expect(await next(), retried('m5', 2));
        final receipt = await retryAndAck(server, 'm5');
        final given = PreKeyId.parse(61)!;
        expect(
          receipt.child('keys')?.child('key')?.child('id')?.content,
          BytesContent(given.wire),
        );

        await server.send(_result(upload, const []));
        expect(await next(), isA<PreKeysUploaded>());
        final held = client().credentials.oneTimePreKeys;
        expect(held[given], isNotNull, reason: 'the upload must not erase it');
        expect(saved.last.oneTimePreKeys[given], isNotNull);
        expect(held.uploadedCount, 60);
        expect(
          await nextFreshId(held),
          PreKeyId.parse(62),
          reason: '61 is used',
        );
      });

      test('after four tries it is only acked, and abandoned', () async {
        final server = await startReceiving();
        for (var tries = 1; tries <= 4; tries++) {
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], copy: tries),
          );
          expect(await next(), retried('m5', tries));
          await retryAndAck(server, 'm5');
        }
        await server.send(_message('m5', _ownPhone, [_Fake.badMac], copy: 5));
        expect(
          await next(),
          isA<MessageAbandoned>()
              .having((e) => e.id.value, 'id', 'm5')
              .having((e) => e.retries, 'retries', 4)
              .having((e) => e.error.failure, 'failure', DecryptFailure.badMac),
        );
        final ack = await nextSent(server);
        expect(ack.tag, 'ack');
        expect(_text(ack, 'id'), 'm5');
      });

      test('a resend after a restart that carries count 4 is only acked, '
          'and abandoned', () async {
        final server = await startReceiving();
        await server.send(
          _message('m5', _ownPhone, [_Fake.badMac], retryCount: 4),
        );
        expect(
          await next(),
          isA<MessageAbandoned>().having((e) => e.retries, 'retries', 4),
        );
        expect((await nextSent(server)).tag, 'ack');
      });

      test('a peer message from our own device is retried as peer', () async {
        final server = await startReceiving();
        await server.send(
          _message('m6', _ownPhone, [_Fake.badMac], type: 'peer_msg'),
        );
        expect(await next(), retried('m6', 1));
        final receipt = await retryAndAck(server, 'm6');
        expect(_text(receipt, 'category'), 'peer');
      });

      test('with every pre-key id held, a try that needs a key goes without '
          'one, the trouble reported, and the copy is acked', () async {
        credentials = credentials.withOneTimePreKeys(
          await withUploaded(OneTimePreKeys.none(lastId: 10), 10),
        );
        final server = await startReceiving();
        await server.send(
          _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
        );
        expect(
          await next(),
          isA<ClientTrouble>().having(
            (e) => e.error,
            'error',
            isA<PreKeyIdsFull>(),
          ),
        );
        expect(
          await next(),
          retried('m5', 2).having((e) => e.withKeys, 'withKeys', isFalse),
        );
        final receipt = await retryAndAck(server, 'm5');
        expect(receipt.child('keys'), isNull);
      });

      test('a message refused on its first copy, whose negative ack failed, '
          'keeps nothing, so the next login refuses it again rather than '
          'receipting it', () async {
        final refused = _message('m5', _ownPhone, [
          _Fake.notProtobuf,
        ], type: 'text');
        var server = await startReceiving();
        await expectIq(server, 'encrypt', 'get');
        server.socket.failNextSend = const SocketClosed();
        await server.send(refused);
        while (await next() is! ClientEnded) {}
        expect(
          log,
          isEmpty,
          reason:
              'a session kept here would make the next copy a duplicate, '
              'which is receipted as delivered',
        );

        credentials = client().credentials;
        server = await startReceiving();
        await expectIq(server, 'encrypt', 'get');
        await server.send(refused);
        expect(await next(), isA<MessageRefused>());
        final answer = await server.receive();
        expect(answer.tag, 'ack');
        expect(_text(answer, 'error'), '491');
      });

      test('a directly given key retires once held for its life, never '
          'before the offline marker', () async {
        final naps = StreamController<Completer<void>>();
        final napping = StreamIterator(naps.stream);
        Future<Completer<void>> nextNap() async {
          expect(await napping.moveNext(), isTrue);
          return napping.current;
        }

        var now = DateTime.utc(2026, 12, 5, 4);
        final (withOld, old) = await giveKey(
          credentials.oneTimePreKeys,
          now.subtract(givenKeyLife),
        );
        final (withBoth, young) = await giveKey(
          withOld,
          now.subtract(givenKeyLife - const Duration(minutes: 1)),
        );
        credentials = credentials.withOneTimePreKeys(withBoth);
        final server = await startReceiving(
          sleep: (_) {
            final nap = Completer<void>();
            naps.add(nap);
            return nap.future;
          },
          clock: () => now,
        );
        await expectIq(server, 'encrypt', 'get');

        Future<void> ping(Completer<void> nap) async {
          nap.complete();
          final request = await expectIq(server, 'w:p', 'get');
          await server.send(_result(request));
        }

        await ping(await nextNap());
        final afterPing = await nextNap();
        await server.send(
          Node(
            'ib',
            content: ChildrenContent([
              Node('offline', attributes: {'count': const TextValue('0')}),
            ]),
          ),
        );
        expect(
          await next(),
          isA<OfflineQueueSent>(),
          reason: 'the ping before the marker retired nothing',
        );
        expect(
          await next(),
          isA<GivenPreKeysRetired>().having((e) => e.preKeys, 'preKeys', [
            old.id,
          ]),
        );
        var held = client().credentials.oneTimePreKeys;
        expect(held[old.id], isNull);
        expect(held[young.id], isNotNull);
        expect(saved.last.oneTimePreKeys[old.id], isNull);

        now = now.add(const Duration(minutes: 1));
        await ping(afterPing);
        expect(
          await next(),
          isA<GivenPreKeysRetired>().having((e) => e.preKeys, 'preKeys', [
            young.id,
          ]),
        );
        held = client().credentials.oneTimePreKeys;
        expect(held[young.id], isNull);
        expect(saved.last.oneTimePreKeys[young.id], isNull);
        await napping.cancel();
      });

      test("the server's offline marker is reported", () async {
        final server = await startReceiving();
        await server.send(
          Node(
            'ib',
            attributes: {'from': const JidValue(serverJid)},
            content: ChildrenContent([
              Node('offline', attributes: {'count': const TextValue('3')}),
            ]),
          ),
        );
        expect(
          await next(),
          isA<OfflineQueueSent>().having((e) => e.count, 'count', 3),
        );
      });

      test('any other <ib> is handled by reading it, as whatsmeow\'s '
          'handleIB does', () async {
        final server = await startReceiving();
        await server.send(
          Node(
            'ib',
            attributes: {'from': const JidValue(serverJid)},
            content: ChildrenContent([
              Node(
                'dirty',
                attributes: {
                  'type': const TextValue('account_sync'),
                  'timestamp': const TextValue('1795442775'),
                },
              ),
            ]),
          ),
        );
        await server.send(
          Node('ib', attributes: {'from': const JidValue(serverJid)}),
        );
        await server.send(
          Node(
            'ib',
            content: ChildrenContent([
              Node('offline', attributes: {'count': const TextValue('0')}),
            ]),
          ),
        );
        expect(await next(), isA<OfflineQueueSent>());
      });
    });

    test('bad padding leaves it on the server, keeping nothing', () async {
      final server = await startReceiving();
      await server.send(_message('m7', _ownPhone, [_Fake.badPadding]));
      expect(
        await next(),
        isA<MessageNotRead>().having(
          (e) => e.reason,
          'reason',
          NotReadReason.badPadding,
        ),
      );
      await server.send(_message('m8', _ownPhone, [_Fake.protocol]));
      expect(await next(), isA<MessageReceipted>());
      await expectReceiptFor(server, 'm8');
      expect(log, ['deliver m8/0', 'session 100000000000004_1.0']);
    });

    test(
      'when handing over fails, nothing is kept and no receipt is sent',
      () async {
        var fail = true;
        final server = await startReceiving(
          using: (
            sessions: sessions,
            senderKeys: senderKeys,
            ownSenderKeys: OwnSenderKeysInMemory([]),
            deliver: (message) async {
              if (fail) {
                fail = false;
                throw const FileSystemException('disk full');
              }
              log.add('deliver ${message.id}/${message.part}');
            },
          ),
        );
        await server.send(_message('m9', _ownPhone, [_Fake.preKey]));
        expect(
          await next(),
          isA<DeliverFailed>()
              .having((e) => e.id.value, 'id', 'm9')
              .having((e) => e.part, 'part', 0)
              .having((e) => e.error, 'error', isA<FileSystemException>()),
        );
        expect(log, isEmpty);
        expect(saved, isEmpty);
        await server.send(_message('m9', _ownPhone, [_Fake.preKey]));
        expect(await next(), isA<OneTimePreKeyUsed>());
        expect(await next(), isA<MessageReceipted>());
        await expectReceiptFor(server, 'm9');
        expect(log, [
          'deliver m9/0',
          'session 100000000000004_1.0',
          'credentials',
        ]);
      },
    );

    test(
      'an Error from handing over is reported, and reading goes on',
      () async {
        var fail = true;
        final server = await startReceiving(
          using: (
            sessions: sessions,
            senderKeys: senderKeys,
            ownSenderKeys: OwnSenderKeysInMemory([]),
            deliver: (message) async {
              if (fail) {
                fail = false;
                throw StateError('a bug in deliver');
              }
              log.add('deliver ${message.id}/${message.part}');
            },
          ),
        );
        await server.send(_message('m9e', _ownPhone, [_Fake.preKey]));
        expect(
          await next(),
          isA<DeliverFailed>()
              .having((e) => e.id.value, 'id', 'm9e')
              .having((e) => e.error, 'error', isA<StateError>()),
        );
        expect(saved, isEmpty);
        await server.send(_message('m9e', _ownPhone, [_Fake.preKey]));
        expect(await next(), isA<OneTimePreKeyUsed>());
        expect(await next(), isA<MessageReceipted>());
        await expectReceiptFor(server, 'm9e');
      },
    );

    test('an Error from a store ends the client, reported first', () async {
      final server = await startReceiving(
        using: (
          sessions: _BrokenSessions(),
          senderKeys: senderKeys,
          ownSenderKeys: OwnSenderKeysInMemory([]),
          deliver: (message) async {},
        ),
      );
      await server.send(_message('m9s', _ownPhone, [_Fake.preKey]));
      expect(
        await next(),
        isA<ClientFailed>().having((e) => e.error, 'error', isA<StateError>()),
      );
      expect(await next(), isA<ClientEnded>());
      expect(await events.moveNext(), isFalse);
    });

    test(
      'state="false" keeps no session, but still drops the pre-key',
      () async {
        final server = await startReceiving();
        await server.send(
          _message('m10', _ownPhone, [_Fake.preKey], state: 'false'),
        );
        expect(await next(), isA<OneTimePreKeyUsed>());
        expect(await next(), isA<MessageReceipted>());
        expect(log, ['deliver m10/0', 'credentials']);
        expect(saved.last.oneTimePreKeys[PreKeyId.parse(7)!], isNull);
        await expectReceiptFor(server, 'm10');
      },
    );

    test('a plaintext that is not a waE2E.Message is refused with a '
        'negative ack, keeping nothing', () async {
      final server = await startReceiving();
      await server.send(_message('m11', _ownPhone, [_Fake.notProtobuf]));
      expect(await next(), isA<MessageRefused>());
      expect(log, isEmpty);
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'message');
      expect(_text(ack, 'id'), 'm11');
      expect(_text(ack, 'error'), '491');
    });

    test('a <status> stanza is read and receipted like a message', () async {
      final server = await startReceiving();
      await server.send(
        _message('s1', _friendLid, [_Fake.protocol], tag: 'status'),
      );
      expect(
        await next(),
        isA<MessageReceipted>().having((e) => e.id.value, 's1', 's1'),
      );
      expect(log.first, 'deliver s1/0');
      await expectReceiptFor(server, 's1');
    });

    test('a refused <status> stanza is nacked as a status, with its '
        'type', () async {
      final server = await startReceiving();
      await server.send(
        _message('s2', _ownPhone, [_Fake.notProtobuf], tag: 'status'),
      );
      expect(await next(), isA<MessageRefused>());
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'status');
      expect(_text(ack, 'type'), 'text');
      expect(_text(ack, 'error'), '491');
    });

    test('a part of a kind not read here leaves it on the server', () async {
      final server = await startReceiving();
      await server.send(_message('m12', _ownPhone, [], unknownKind: true));
      expect(
        await next(),
        isA<MessageNotRead>().having(
          (e) => e.reason,
          'reason',
          NotReadReason.unknownPart,
        ),
      );
      await server.send(_message('m13', _ownPhone, [_Fake.protocol]));
      expect(await next(), isA<MessageReceipted>());
      await expectReceiptFor(server, 'm13');
    });

    test('a stanza with no copy for this device is acked, with no receipt '
        'and nothing handed over', () async {
      final server = await startReceiving();
      await server.send(
        Node(
          'message',
          attributes: {
            'from': JidValue(_friendLid),
            'type': const TextValue('text'),
            'id': const TextValue('m30'),
            't': const TextValue('1795442775'),
          },
          content: ChildrenContent([
            Node(
              'unavailable',
              attributes: {'type': const TextValue('view_once')},
            ),
          ]),
        ),
      );
      expect(
        await next(),
        isA<MessageUnavailable>()
            .having((e) => e.id.value, 'id', 'm30')
            .having((e) => e.kind, 'kind', UnavailableKind.viewOnce),
      );
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'message');
      expect(_text(ack, 'id'), 'm30');
      expect(ack.attributes['error'], isNull);
      expect(log, isEmpty);
      await server.send(_message('m31', _ownPhone, [_Fake.protocol]));
      expect(await next(), isA<MessageReceipted>());
      await expectReceiptFor(server, 'm31');
    });

    test('a <call> is acked with its class, id and type, and reported as '
        'unhandled', () async {
      final server = await startReceiving();
      final call = Node(
        'call',
        attributes: {
          'from': JidValue(_friendLid),
          'id': const TextValue('c1'),
          't': const TextValue('1795442775'),
        },
        content: ChildrenContent([
          Node(
            'offer',
            attributes: {
              'call-id': const TextValue('ABCD'),
              'call-creator': JidValue(_friendLid),
            },
          ),
        ]),
      );
      await server.send(call);
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'call');
      expect(_text(ack, 'id'), 'c1');
      expect(ack.attributes['to'], JidValue(_friendLid));
      expect(
        await next(),
        isA<NodeUnhandled>().having((e) => e.node.tag, 'tag', 'call'),
      );
    });

    test('deliver may wait for a query: its reply is read meanwhile, as '
        'in whatsmeow', () async {
      final looked = Completer<List<UserSyncEntry>>();
      final server = await startReceiving(
        using: (
          sessions: sessions,
          senderKeys: senderKeys,
          ownSenderKeys: OwnSenderKeysInMemory([]),
          deliver: (message) async {
            log.add('deliver ${message.id}/${message.part}');
            looked.complete(
              await client().lookUpUsers(UserSyncLookup.devices, [
                const UserAtServerJid('61411111111', JidServer.user),
              ]),
            );
          },
        ),
      );
      await server.send(_message('q1', _ownPhone, [_Fake.protocol]));
      Node request;
      do {
        request = await server.receive();
      } while (_text(request, 'xmlns') != 'usync');
      await server.send(
        _result(request, [
          Node('usync', content: ChildrenContent([Node('list')])),
        ]),
      );
      expect(await looked.future, isEmpty);
      expect(
        await next(),
        isA<MessageReceipted>().having((e) => e.id.value, 'id', 'q1'),
      );
      await expectReceiptFor(server, 'q1');
    });

    test('nodes still waiting when the connection ends are dropped '
        'unhandled, as in whatsmeow', () async {
      final release = Completer<void>();
      final server = await startReceiving(
        using: (
          sessions: sessions,
          senderKeys: senderKeys,
          ownSenderKeys: OwnSenderKeysInMemory([]),
          deliver: (message) async {
            log.add('deliver ${message.id}/${message.part}');
            await release.future;
          },
        ),
      );
      await server.send(_message('d1', _ownPhone, [_Fake.protocol]));
      while (!log.contains('deliver d1/0')) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      await server.send(_message('d2', _ownPhone, [_Fake.protocol]));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await server.socket.close();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      release.complete();
      final seen = <ClientEvent>[];
      while (await events.moveNext()) {
        seen.add(events.current);
      }
      expect(seen.last, isA<ClientEnded>());
      expect(log.where((line) => line.startsWith('deliver')), ['deliver d1/0']);
    });

    test('without a receiver, messages are left alone', () async {
      final server = await start();
      await server.send(_message('m14', _ownPhone, [_Fake.preKey]));
      expect(await next(), isA<NodeUnhandled>());
      await server.send(_countNotification(40));
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'notification');
    });

    test('a receipt is acknowledged and reported, even without a '
        'receiver', () async {
      final server = await start();
      await server.send(_receipt('r1', type: 'read'));
      expect(
        await next(),
        isA<ReceiptArrived>()
            .having((e) => e.receipt.kind, 'kind', ReceiptKind.read)
            .having(
              (e) => [for (final id in e.receipt.messageIds) id.value],
              'ids',
              ['r1'],
            )
            .having((e) => e.receipt.device, 'device', _contact),
      );
      final ack = await nextSent(server);
      expect(ack.tag, 'ack');
      expect(ack.attributes, {
        'class': const TextValue('receipt'),
        'id': const TextValue('r1'),
        'to': JidValue(_contact),
        'type': const TextValue('read'),
      });
    });

    test('a retry receipt is not acknowledged', () async {
      final server = await start();
      await server.send(_receipt('r2', type: 'retry'));
      expect(await next(), isA<NodeUnhandled>());
      await server.send(_receipt('r3'));
      expect(
        await next(),
        isA<ReceiptArrived>().having(
          (e) => e.receipt.kind,
          'kind',
          ReceiptKind.delivered,
        ),
      );
      final ack = await nextSent(server);
      expect(_text(ack, 'id'), 'r3', reason: 'r2 got no ack');
      expect(ack.attributes.containsKey('type'), isFalse);
    });

    test('a group\'s receipts sent together are each reported, and acked '
        'once', () async {
      const group = UserAtServerJid('120363000000000000', JidServer.group);
      final server = await start();
      await server.send(
        Node(
          'receipt',
          attributes: const {
            'from': JidValue(group),
            'id': TextValue('g1'),
            'type': TextValue('read'),
          },
          content: ChildrenContent([
            Node(
              'participants',
              attributes: const {'key': TextValue('3EB0AA')},
              content: ChildrenContent([
                for (final device in [_friendLid, _contact])
                  Node(
                    'user',
                    attributes: {
                      'jid': JidValue(device),
                      't': const TextValue('1795442801'),
                    },
                  ),
              ]),
            ),
          ]),
        ),
      );
      for (final device in [_friendLid, _contact]) {
        expect(
          await next(),
          isA<ReceiptArrived>()
              .having((e) => e.receipt.kind, 'kind', ReceiptKind.read)
              .having((e) => e.receipt.device, 'device', device),
        );
      }
      expect(_text(await nextSent(server), 'id'), 'g1');
      await server.send(_receipt('r9'));
      expect(await next(), isA<ReceiptArrived>());
      expect(_text(await nextSent(server), 'id'), 'r9', reason: 'one ack');
    });

    group('in a group', () {
      final friendAddress = SignalAddress.of(_friend).toString();

      TypeMatcher<MessageReceipted> receipted(
        String id, {
        int parts = 1,
        int again = 0,
      }) => isA<MessageReceipted>()
          .having((e) => e.id.value, 'id', id)
          .having((e) => e.parts, 'parts', parts)
          .having((e) => e.again, 'again', again);

      String? text(ReceivedMessage message) => switch (message.content) {
        E2EContent(:final message) => message.conversation,
        ArmadilloContent() => null,
      };

      test('the sender key from a direct part is kept before the group '
          'part it opens', () async {
        final sender = await SenderKeySender.start(keyId: 9);
        distribution = sender.distribution();
        final server = await startReceiving();
        await server.send(
          _groupMessage('g1', _friend, [
            _senderKeyPart(),
            await _groupPart(sender, 'hello group'),
          ]),
        );
        expect(
          await next(),
          isA<SenderKeyKept>()
              .having((e) => e.id.value, 'id', 'g1')
              .having((e) => e.keyId, 'keyId', 9)
              .having((e) => e.group.group, 'group', _group),
        );
        expect(
          await next(),
          receipted('g1', parts: 2).having((e) => e.kinds, 'kinds', [
            EncryptionKind.message,
            EncryptionKind.senderKeyMessage,
          ]),
        );
        expect(log, [
          'deliver g1/0',
          'session $friendAddress',
          'sender key $friendAddress',
          'deliver g1/1',
          'sender key $friendAddress',
        ]);
        expect(delivered.last.chat, _group);
        expect(delivered.last.sender, _friend);
        expect(delivered.last.senderInOtherForm, _friendLid);
        expect(delivered.last.chatInOtherForm, isNull);
        expect(delivered.last.sentAt, DateTime.utc(2026, 11, 23, 14, 6, 15));
        expect(text(delivered.last), 'hello group');
        final receipt = await nextSent(server);
        expect(_text(receipt, 'id'), 'g1');
        expect(receipt.attributes['participant'], JidValue(_friend));
      });

      test('a later group message is read with the kept key', () async {
        final sender = await SenderKeySender.start();
        distribution = sender.distribution();
        final server = await startReceiving();
        await server.send(_groupMessage('g2', _friend, [_senderKeyPart()]));
        expect(await next(), isA<SenderKeyKept>());
        expect(await next(), receipted('g2'));
        await sender.encrypt([1]); // one the server lost: skipped, kept
        await server.send(
          _groupMessage('g3', _friend, [await _groupPart(sender, 'third')]),
        );
        expect(await next(), receipted('g3'));
        expect(text(delivered.last), 'third');
      });

      test('a group message with no sender key gets a retry receipt with '
          'keys at once', () async {
        final sender = await SenderKeySender.start();
        final server = await startReceiving();
        await server.send(
          _groupMessage('g4', _friend, [await _groupPart(sender, 'lost')]),
        );
        expect(
          await next(),
          isA<RetryReceiptSent>()
              .having((e) => e.tries, 'tries', 1)
              .having((e) => e.withKeys, 'withKeys', isTrue)
              .having(
                (e) => e.error.failure,
                'failure',
                DecryptFailure.noSenderKey,
              ),
        );
        final receipt = await nextSent(server);
        expect(_text(receipt, 'type'), 'retry');
        expect(receipt.attributes['to'], JidValue(_group));
        expect(receipt.attributes['participant'], JidValue(_friend));
        expect(receipt.child('keys'), isNotNull);
        final ack = await nextSent(server);
        expect(ack.tag, 'ack');
        expect(ack.attributes['participant'], JidValue(_friend));
        expect(log, ['credentials'], reason: 'only the given pre-key');
      });

      test('a group part after a direct part that gave no key is retried '
          'without keys', () async {
        final sender = await SenderKeySender.start();
        final server = await startReceiving();
        await server.send(
          _groupMessage('g5', _friend, [
            _enc('msg', [_Fake.protocol.index]),
            await _groupPart(sender, 'lost'),
          ]),
        );
        expect(
          await next(),
          isA<RetryReceiptSent>()
              .having((e) => e.tries, 'tries', 1)
              .having((e) => e.withKeys, 'withKeys', isFalse),
        );
      });

      test('a group message sent before the key was given is receipted '
          'unread', () async {
        final sender = await SenderKeySender.start();
        final early = await _groupPart(sender, 'before you joined');
        distribution = sender.distribution();
        final server = await startReceiving();
        await server.send(
          _groupMessage('g5', _friend, [_senderKeyPart(), early]),
        );
        expect(await next(), isA<SenderKeyKept>());
        expect(
          await next(),
          receipted('g5').having((e) => e.neverReadable, 'neverReadable', 1),
        );
        expect(delivered, hasLength(1));
        await expectReceiptFor(server, 'g5');
      });

      test('a stanza sent twice hands its group part over once: the key '
          'given again does not wind the chain back', () async {
        final sender = await SenderKeySender.start();
        distribution = sender.distribution();
        final stanza = _groupMessage('g6', _friend, [
          _senderKeyPart(),
          await _groupPart(sender, 'once'),
        ]);
        final server = await startReceiving();
        await server.send(stanza);
        expect(await next(), isA<SenderKeyKept>());
        expect(await next(), receipted('g6', parts: 2));
        await server.send(stanza);
        expect(await next(), isA<SenderKeyKept>());
        expect(await next(), receipted('g6', again: 1));
        expect([for (final m in delivered) text(m)], ['', 'once', '']);
      });

      test('when handing over the group part fails, its key is not moved '
          'on, and the redelivery reads it', () async {
        final sender = await SenderKeySender.start();
        distribution = sender.distribution();
        var fail = true;
        final server = await startReceiving(
          using: (
            sessions: sessions,
            senderKeys: senderKeys,
            ownSenderKeys: OwnSenderKeysInMemory([]),
            deliver: (message) async {
              if (message.part == 1 && fail) {
                fail = false;
                throw const FileSystemException('disk full');
              }
              log.add('deliver ${message.id}/${message.part}');
              delivered.add(message);
            },
          ),
        );
        final stanza = _groupMessage('g7', _friend, [
          _senderKeyPart(),
          await _groupPart(sender, 'after the crash'),
        ]);
        await server.send(stanza);
        expect(await next(), isA<SenderKeyKept>());
        expect(
          await next(),
          isA<DeliverFailed>().having((e) => e.part, 'part', 1),
        );
        await server.send(stanza);
        expect(await next(), isA<SenderKeyKept>());
        expect(await next(), receipted('g7', parts: 2));
        expect(text(delivered.last), 'after the crash');
      });

      test(
        'a sender key sent from our own phone is unwrapped and kept',
        () async {
          final sender = await SenderKeySender.start(keyId: 4);
          distribution = sender.distribution();
          final server = await startReceiving();
          await server.send(
            _groupMessage('g8', _ownPhone, [
              _enc('msg', [_Fake.senderKeyFromOwnDevice.index]),
              await _groupPart(sender, 'from my phone'),
            ]),
          );
          expect(
            await next(),
            isA<SenderKeyKept>().having((e) => e.keyId, 'keyId', 4),
          );
          expect(await next(), receipted('g8', parts: 2));
          expect(text(delivered.last), 'from my phone');
          expect(delivered.last.fromThisAccount, isTrue);
        },
      );

      test('a malformed sender key is reported and skipped', () async {
        distribution = [0x33, 0xff];
        final server = await startReceiving();
        await server.send(_groupMessage('g9', _friend, [_senderKeyPart()]));
        expect(
          await next(),
          isA<ClientTrouble>().having(
            (e) => e.doing,
            'doing',
            'reading the sender key in message g9',
          ),
        );
        expect(await next(), receipted('g9'));
      });

      test(
        'a sender-key part outside a group leaves it on the server',
        () async {
          final sender = await SenderKeySender.start();
          final server = await startReceiving();
          await server.send(
            Node(
              'message',
              attributes: {
                'from': JidValue(_friend),
                'type': const TextValue('text'),
                'id': const TextValue('m16'),
              },
              content: ChildrenContent([await _groupPart(sender, 'odd')]),
            ),
          );
          expect(
            await next(),
            isA<MessageNotRead>().having(
              (e) => e.reason,
              'reason',
              NotReadReason.unknownPart,
            ),
          );
        },
      );
    });
  });
}

final _contact = DeviceJid('100000000000009', JidDomain.lid, 9);

/// A receipt from [_contact] for message [id].
Node _receipt(String id, {String? type}) => Node(
  'receipt',
  attributes: {
    'from': JidValue(_contact),
    'id': TextValue(id),
    'type': ?(type == null ? null : TextValue(type)),
  },
);

final _ownPhone = DeviceJid('100000000000004', JidDomain.lid, 0);

final _friend = DeviceJid('61411111111', JidDomain.whatsapp, 0);
final _friendLid = DeviceJid('204061100000001', JidDomain.lid, 0);

/// What [_fakeDecrypt] does with a part, chosen by its one byte.
enum _Fake {
  /// Decrypts a text message, using one-time pre-key 7.
  preKey,

  /// Decrypts a protocol message.
  protocol,
  duplicate,
  badMac,
  badPadding,
  notProtobuf,

  /// Decrypts a sender-key distribution message.
  senderKey,

  /// Decrypts one wrapped as sent from this account's own device.
  senderKeyFromOwnDevice,
}

final _group = const UserAtServerJid('120363000000000000', JidServer.group);

/// A group stanza from [participant], with [parts] as its `<enc>`s.
Node _groupMessage(String id, Jid participant, List<Node> parts) => Node(
  'message',
  attributes: {
    'from': JidValue(_group),
    'participant': JidValue(participant),
    'participant_lid': JidValue(_friendLid),
    'type': const TextValue('text'),
    'id': TextValue(id),
    't': const TextValue('1795442775'),
  },
  content: ChildrenContent(parts),
);

Node _enc(String type, List<int> bytes) => Node(
  'enc',
  attributes: {'v': const TextValue('2'), 'type': TextValue(type)},
  content: BytesContent(bytes),
);

/// A direct part that [_fakeDecrypt] opens to a sender-key distribution.
Node _senderKeyPart() => _enc('msg', [_Fake.senderKey.index]);

/// [text] as [sender]'s next group message, padded as WhatsApp pads.
Future<Node> _groupPart(SenderKeySender sender, String text) async => _enc(
  'skmsg',
  await sender.encrypt(_padded(e2e.Message()..conversation = text)),
);

Node _message(
  String id,
  Jid from,
  List<_Fake> parts, {
  bool peer = false,
  String type = 'text',
  String? state,
  int? retryCount,
  bool unknownKind = false,
  int copy = 0,
  String tag = 'message',
}) => Node(
  tag,
  attributes: {
    'from': JidValue(from),
    'type': TextValue(type),
    'id': TextValue(id),
    if (peer) 'category': const TextValue('peer'),
    't': const TextValue('1795442775'),
  },
  content: ChildrenContent([
    for (final part in parts)
      Node(
        'enc',
        attributes: {
          'v': const TextValue('2'),
          'type': TextValue(part == _Fake.preKey ? 'pkmsg' : 'msg'),
          if (state != null) 'state': TextValue(state),
          if (retryCount != null) 'count': TextValue('$retryCount'),
        },
        // The second byte tells a sender's re-encryptions apart: each has
        // new ciphertext.
        content: BytesContent([part.index, copy]),
      ),
    if (unknownKind)
      Node(
        'enc',
        attributes: {
          'v': const TextValue('2'),
          'type': const TextValue('msmsg'),
        },
        content: BytesContent([0]),
      ),
  ]),
);

Uint8List _padded(e2e.Message message) =>
    Uint8List.fromList([...message.writeToBuffer(), 1]);

/// A session whose other device has identity key [remoteIdentity]; every
/// session [_fakeDecrypt] gives back has all zeros.
Future<SessionRecord> _sessionTrusting(Uint8List remoteIdentity) async =>
    SessionRecord(
      SessionState(
        rootKey: Uint8List(32),
        localIdentity: Uint8List(32),
        remoteIdentity: remoteIdentity,
        baseKey: Uint8List(32),
        remoteRegistrationId: 1,
        senderRatchet: await X25519KeyPair.generate(),
        senderChain: ChainKey(Uint8List(32), 0),
        previousCounter: 0,
        receiverChains: const [],
      ),
    );

Future<Decrypted> _fakeDecrypt(
  SessionRecord? _,
  EncryptedPart part,
  List<int> distribution,
) async {
  final session = await _sessionTrusting(Uint8List(32));
  Decrypted ok(List<int> plaintext, [PreKeyId? used]) => (
    plaintext: Uint8List.fromList(plaintext),
    session: session,
    usedPreKey: used,
  );
  return switch (_Fake.values[part.ciphertext.first]) {
    _Fake.preKey => ok(
      _padded(e2e.Message()..conversation = 'hi'),
      PreKeyId.parse(7),
    ),
    _Fake.protocol => ok(
      _padded(
        e2e.Message()
          ..protocolMessage = (e2e.ProtocolMessage()
            ..type = e2e.ProtocolMessage_Type.HISTORY_SYNC_NOTIFICATION),
      ),
    ),
    _Fake.duplicate => throw const SignalDecryptException(
      DecryptFailure.duplicate,
    ),
    _Fake.badMac => throw const SignalDecryptException(DecryptFailure.badMac),
    _Fake.badPadding => ok([7]),
    _Fake.notProtobuf => ok([0xff, 0xff, 0xff, 1]),
    _Fake.senderKey => ok(_padded(_carrying(distribution))),
    _Fake.senderKeyFromOwnDevice => ok(
      _padded(
        e2e.Message()
          ..deviceSentMessage = (e2e.DeviceSentMessage()
            ..destinationJID = '${_group.user}@${_group.server.wire}'
            ..message = _carrying(distribution)),
      ),
    ),
  };
}

e2e.Message _carrying(List<int> distribution) =>
    e2e.Message()
      ..senderKeyDistributionMessage = (e2e.SenderKeyDistributionMessage()
        ..groupID = '${_group.user}@${_group.server.wire}'
        ..axolotlSenderKeyDistributionMessage = distribution);

/// Sender keys kept in memory, noting each save in [log].
final class _SenderKeys implements SenderKeyStore {
  _SenderKeys(this.log);

  final List<String> log;
  final Map<SenderKeyName, SenderKeyRecord> _held = {};

  @override
  Future<SenderKeyRecord> load(SenderKeyName name) async =>
      _held[name] ?? SenderKeyRecord.empty;

  @override
  Future<void> save(SenderKeyName name, SenderKeyRecord record) async {
    log.add('sender key ${name.sender}');
    _held[name] = record;
  }
}

/// Sessions kept in memory, noting each save in [log].
/// A store with a bug: every load throws an [Error].
final class _BrokenSessions implements SignalSessionStore {
  @override
  Future<SessionRecord?> load(SignalAddress address) async =>
      throw StateError('a bug in the store');

  @override
  Future<void> save(SignalAddress address, SessionRecord session) async {}
}

final class _Sessions implements SignalSessionStore {
  _Sessions(this.log);

  final List<String> log;
  final Map<SignalAddress, SessionRecord> _held = {};

  @override
  Future<SessionRecord?> load(SignalAddress address) async => _held[address];

  @override
  Future<void> save(SignalAddress address, SessionRecord session) async {
    log.add('session $address');
    _held[address] = session;
  }
}
