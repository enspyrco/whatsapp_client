// LinkedSession end to end against a fake server: the login, whatsmeow's
// post-login pre-key top-up and active mark, refills on the server's
// count notification, and the ways each can go wrong.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart'
    show SocketClosed;
import 'package:is_whatsapp_linked_device/src/connection/info_queries.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_credentials.dart';
import 'package:is_whatsapp_linked_device/src/pairing/linked_account.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:is_whatsapp_linked_device/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:is_whatsapp_linked_device/src/session/incoming_message.dart';
import 'package:is_whatsapp_linked_device/src/session/incoming_receipt.dart';
import 'package:is_whatsapp_linked_device/src/session/linked_session.dart';
import 'package:is_whatsapp_linked_device/src/session/part_decryption.dart';
import 'package:is_whatsapp_linked_device/src/session/pre_key_bundle_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/session/received_message.dart';
import 'package:is_whatsapp_linked_device/src/session/retry_receipt_records.dart';
import 'package:is_whatsapp_linked_device/src/session/user_sync_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/signal/key_agreement.dart';
import 'package:is_whatsapp_linked_device/src/signal/one_time_pre_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/ratchet_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_key_files.dart';
import 'package:is_whatsapp_linked_device/src/signal/sender_keys.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_address.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_session_files.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';
import 'support/pair_success_fixture.dart';
import 'support/pre_key_stores.dart';
import 'support/sender_key_sender.dart';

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
    MessageReceiver? receiver,
    PartDecrypter? decrypt,
    RetryReceiptRecords? records,
    Future<void> Function(Duration)? sleep,
    DateTime Function()? clock,
    GivenKeyLimits limits = defaultGivenKeyLimits,
  }) async {
    final keys = credentials.keys;
    final starting = LinkedSession.start(
      credentials: credentials,
      save: save ?? (c) async => saved.add(c),
      receiver: receiver,
      decrypt: decrypt,
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: sleep ?? _never,
      clock: clock ?? DateTime.now,
      retryRecords: records,
      givenKeyLimits: limits,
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

  group('looking up users', () {
    const phone = UserAtServerJid('61400000001', JidServer.user);

    /// Starts a stocked session and lets the post-login iqs through.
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
      final lookup = session().lookUpUsers(UserSyncLookup.devices, [phone]);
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
      final lookup = session().lookUpUsers(UserSyncLookup.devices, [phone]);
      final request = await expectIq(server, 'usync', 'get');
      await server.send(_result(request));
      await expectLater(lookup, throwsA(isA<InfoQueryError>()));
    });

    test('fetches bundles with an encrypt get and reads the reply', () async {
      final server = await loggedIn();
      final device = DeviceJid(phone.user, JidDomain.whatsapp, 4);
      final fetch = session().fetchPreKeyBundles([device]);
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
      final fetch = session().fetchPreKeyBundles([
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
      isA<SessionTrouble>()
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

  test('the session ends only once work already on its strand is done, and '
      'holds its retry record until then', () async {
    final saving = Completer<void>();
    final release = Completer<void>();
    final records = RetryReceiptRecords();
    final server = await start(
      save: (c) async {
        saved.add(c);
        if (!saving.isCompleted) saving.complete();
        await release.future;
      },
      records: records,
    );
    final count = await expectIq(server, 'encrypt', 'get');
    await server.send(_result(count, [_count(0)]));
    expect(await next(), isA<PreKeysCounted>());
    await saving.future;
    await server.socket.close();

    var ended = false;
    final ending = () async {
      while (await next() is! SessionEnded) {}
      ended = true;
    }();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(ended, isFalse, reason: 'the upload is still saving its keys');
    expect(records.connected, throwsStateError, reason: 'still held');

    release.complete();
    await ending;
    records.connected().end();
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

  group('receiving', () {
    late List<String> log;
    late List<ReceivedMessage> delivered;
    late _Sessions sessions;
    late _SenderKeys senderKeys;
    late MessageReceiver receiver;

    /// What a [_Fake.senderKey] part carries.
    var distribution = <int>[];

    /// How many credentials saves succeed before one throws, as a full disk
    /// would; null for never.
    int? savesBeforeFailure;

    setUp(() async {
      log = [];
      delivered = [];
      savesBeforeFailure = null;
      sessions = _Sessions(log);
      senderKeys = _SenderKeys(log);
      credentials = credentials.withOneTimePreKeys(await uploadedKeys(10));
      receiver = (
        sessions: sessions,
        senderKeys: senderKeys,
        deliver: (message) async {
          log.add('deliver ${message.id}/${message.part}');
          delivered.add(message);
        },
      );
    });

    Future<ServerSide> startReceiving({
      MessageReceiver? using,
      RetryReceiptRecords? records,
      Future<void> Function(Duration)? sleep,
      DateTime Function()? clock,
      GivenKeyLimits limits = defaultGivenKeyLimits,
    }) => start(
      save: (c) async {
        if (savesBeforeFailure case final left?) {
          savesBeforeFailure = left - 1;
          if (left == 0) throw const FileSystemException('disk full');
        }
        log.add('credentials');
        saved.add(c);
      },
      receiver: using ?? receiver,
      decrypt: (session, part) => _fakeDecrypt(session, part, distribution),
      records: records,
      sleep: sleep,
      clock: clock,
      limits: limits,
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
            .having((e) => e.id, 'id', 'm1')
            .having((e) => e.preKey, 'preKey', PreKeyId.parse(7)),
      );
      expect(
        await next(),
        isA<MessageReceipted>()
            .having((e) => e.id, 'id', 'm1')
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
              .having((e) => e.id, 'id', id)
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

      test('two senders using the same id are counted apart', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _friend, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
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
        final held = session().credentials.oneTimePreKeys;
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
              .having((e) => e.id, 'id', 'm5')
              .having(
                (e) => e.reason,
                'reason',
                isA<RetriesSpent>().having((r) => r.retries, 'retries', 4),
              ),
        );
        final ack = await nextSent(server);
        expect(ack.tag, 'ack');
        expect(_text(ack, 'id'), 'm5');
      });

      test('a late failing copy after the message decrypted is only '
          'acked', () async {
        final server = await startReceiving();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.protocol]));
        expect(await next(), isA<MessageReceipted>());
        await expectReceiptFor(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.badMac], copy: 1));
        final ack = await nextSent(server);
        expect(ack.tag, 'ack');
        expect(_text(ack, 'id'), 'm5');
        await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
        expect(
          await next(),
          isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
          reason: 'no retry receipt event for the late copy',
        );
      });

      test("a sender's second re-encryption of a message already delivered "
          'is kept, not handed over again, and answered with the first '
          'receipt', () async {
        final server = await startReceiving();
        await expectIq(server, 'encrypt', 'get');
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');
        await server.send(_message('m5', _ownPhone, [_Fake.protocol], copy: 1));
        expect(
          await next(),
          isA<MessageReceipted>().having((e) => e.parts, 'parts', 1),
        );
        final first = await server.receiveBytes();
        log.clear();

        await server.send(_message('m5', _ownPhone, [_Fake.protocol], copy: 2));
        expect(
          await next(),
          isA<MessageReceipted>()
              .having((e) => e.parts, 'parts', 0)
              .having((e) => e.again, 'again', 1),
        );
        expect(await server.receiveBytes(), first);
        expect(delivered, hasLength(1), reason: 'handed over once');
        expect(log, ['session 100000000000004_1.0'], reason: 'ratchet kept');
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

      group('when no key can be given', () {
        final phone = SignalAddress.of(_ownPhone)!;
        const onePerSender = (perSender: 1, overall: 16384);

        TypeMatcher<MessageNotRead> notRead(String id, NotReadReason reason) =>
            isA<MessageNotRead>()
                .having((e) => e.id, 'id', id)
                .having((e) => e.reason, 'reason', reason);

        /// Key 7, the one [_Fake.preKey] uses, given to our phone.
        Future<void> phoneHoldsKey7() async {
          final (held, given) = await giveKey(
            await uploadedKeys(6),
            phone,
            DateTime.now(),
          );
          expect(given.id, PreKeyId.parse(7));
          credentials = credentials.withOneTimePreKeys(held);
        }

        int keyIdIn(Node receipt) =>
            switch (receipt.child('keys')?.child('key')?.child('id')?.content) {
              BytesContent(:final bytes) =>
                bytes[0] << 16 | bytes[1] << 8 | bytes[2],
              _ => -1,
            };

        test('the copy is left unanswered and unrecorded, then answered on '
            'this connection once a key is used, its delivered part not '
            'handed over again', () async {
          await phoneHoldsKey7();
          final records = RetryReceiptRecords();
          final server = await startReceiving(
            records: records,
            limits: onePerSender,
          );
          // Two parts carry no count, so a second copy is what reaches try
          // 2, the first that needs a key.
          await server.send(
            _message('m5', _ownPhone, [_Fake.protocol, _Fake.badMac]),
          );
          expect(await next(), retried('m5', 1));
          await retryAndAck(server, 'm5');
          await server.send(
            _message('m5', _ownPhone, [_Fake.protocol, _Fake.badMac], copy: 1),
          );
          expect(
            await next(),
            notRead(
              'm5',
              NotReadReason.givenKeyLimit,
            ).having((e) => e.detail, 'detail', '$phone holds 1 given keys'),
          );

          await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          expect(
            await next(),
            retried('m5', 2).having((e) => e.withKeys, 'withKeys', isTrue),
          );
          await expectReceiptFor(server, 'm1');
          final receipt = await retryAndAck(server, 'm5');
          expect(_text(receipt.child('retry')!, 'count'), '2');
          expect(keyIdIn(receipt), 8);
          expect(
            [
              for (final line in log)
                if (line.startsWith('deliver')) line,
            ],
            ['deliver m5/0', 'deliver m5/0', 'deliver m1/0'],
            reason:
                'each copy hands over its first part, as a retry does; '
                'answering the deferred copy hands over nothing again',
          );
        });

        test('a sender at its limit defers only its own messages', () async {
          await phoneHoldsKey7();
          final server = await startReceiving(limits: onePerSender);
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(await next(), notRead('m5', NotReadReason.givenKeyLimit));
          await server.send(
            _message('m6', _friend, [_Fake.badMac], retryCount: 1),
          );
          expect(
            await next(),
            retried('m6', 2).having((e) => e.withKeys, 'withKeys', isTrue),
          );
          await retryAndAck(server, 'm6');
        });

        test('the device-wide limit defers every sender', () async {
          await phoneHoldsKey7();
          final server = await startReceiving(
            limits: (perSender: 8, overall: 1),
          );
          await server.send(
            _message('m6', _friend, [_Fake.badMac], retryCount: 1),
          );
          expect(
            await next(),
            notRead('m6', NotReadReason.givenKeyLimit).having(
              (e) => e.detail,
              'detail',
              'this device holds 1 given keys',
            ),
          );
        });

        test('a deferred copy whose answer fails to save stays deferred, and '
            'is answered at the next freed key', () async {
          await phoneHoldsKey7();
          final server = await startReceiving(limits: onePerSender);
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(await next(), notRead('m5', NotReadReason.givenKeyLimit));
          // m1's own save (dropping key 7) goes through; the save of the
          // key made for m5 fails.
          savesBeforeFailure = 1;
          await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          expect(
            await next(),
            isA<SessionTrouble>().having(
              (e) => e.doing,
              'doing',
              'answering message m5',
            ),
          );
          // Key 7 again: no longer held, but a use marks a key freed, which
          // is when deferred copies are tried.
          await server.send(_message('m2', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          expect(
            await next(),
            retried('m5', 2).having((e) => e.withKeys, 'withKeys', isTrue),
          );
        });

        test('a deferred copy of a message since delivered is never '
            'answered', () async {
          await phoneHoldsKey7();
          final server = await startReceiving(limits: onePerSender);
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(await next(), notRead('m5', NotReadReason.givenKeyLimit));
          await server.send(
            _message('m5', _ownPhone, [_Fake.protocol], copy: 1),
          );
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm5'),
          );
          await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
            reason: 'no retry receipt, and no key, for the delivered m5',
          );
          expect(
            session().credentials.oneTimePreKeys.refusalFor(
              phone,
              limits: onePerSender,
            ),
            isNull,
            reason: 'no key was given for it',
          );
        });

        test('one sender gets no more deferred copies remembered than its '
            'key limit, and the event says the rest wait for the next '
            'login', () async {
          await phoneHoldsKey7();
          final server = await startReceiving(limits: onePerSender);
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(
            await next(),
            notRead(
              'm5',
              NotReadReason.givenKeyLimit,
            ).having((e) => e.detail, 'detail', isNot(contains('next login'))),
          );
          await server.send(
            _message('m6', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(
            await next(),
            notRead(
              'm6',
              NotReadReason.givenKeyLimit,
            ).having((e) => e.detail, 'detail', contains('next login')),
          );
          await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          expect(await next(), retried('m5', 2));
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
            reason: 'm6 was not remembered',
          );
        });

        test('with every id held the copy waits, and takes the id a used '
            'key frees', () async {
          credentials = credentials.withOneTimePreKeys(
            await withUploaded(OneTimePreKeys.none(lastId: 10), 10),
          );
          final server = await startReceiving();
          await server.send(
            _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1),
          );
          expect(await next(), notRead('m5', NotReadReason.preKeyIdsFull));
          await server.send(_message('m1', _ownPhone, [_Fake.preKey]));
          expect(await next(), isA<OneTimePreKeyUsed>());
          expect(await next(), isA<MessageReceipted>());
          expect(await next(), retried('m5', 2));
          await expectReceiptFor(server, 'm1');
          final receipt = await retryAndAck(server, 'm5');
          expect(keyIdIn(receipt), 7, reason: 'the id came back');
        });
      });

      group('across logins', () {
        late RetryReceiptRecords records;

        setUp(() => records = RetryReceiptRecords());

        /// A login whose post-login iq is already read, so the next send
        /// from the client is the one the test makes it send.
        Future<ServerSide> quietLogin({RetryReceiptRecords? using}) async {
          final server = await startReceiving(records: using ?? records);
          await expectIq(server, 'encrypt', 'get');
          return server;
        }

        /// [quietLogin] with the credentials the last session saved, as a
        /// restart loads them.
        Future<ServerSide> loginAgain({RetryReceiptRecords? using}) {
          credentials = session().credentials;
          return quietLogin(using: using);
        }

        /// The events up to the session's end.
        Future<List<SessionEvent>> untilEnded() async {
          final seen = <SessionEvent>[];
          while (seen.lastOrNull is! SessionEnded) {
            seen.add(await next());
          }
          return seen;
        }

        int keyIdOf(Node receipt) =>
            _idOf(receipt.child('keys')!.child('key')!);

        /// m5 on its second try, so its receipt carries a key.
        Node c0() => _message('m5', _ownPhone, [_Fake.badMac], retryCount: 1);

        test('a receipt whose ack failed goes out again at the next login: '
            'the same bytes and key, though the key was spent since', () async {
          var server = await quietLogin();
          server.socket
            ..failNextSend = const SocketClosed()
            ..sendsBeforeFailing = 1;
          await server.send(c0());
          expect(await next(), retried('m5', 2));
          final first = await server.receiveBytes();
          final given = PreKeyId.parse(keyIdOf(decodeBinaryNode(first)))!;
          final ended = await untilEnded();
          expect(ended.whereType<SessionTrouble>(), hasLength(1));
          final held = session().credentials.oneTimePreKeys;
          expect(held[given], isNotNull);
          expect(held.givenAt(given), isNotNull);

          credentials = session().credentials;
          credentials = credentials.withOneTimePreKeys(
            credentials.oneTimePreKeys.without(given),
          );
          server = await quietLogin();
          final savesBefore = saved.length;
          await server.send(c0());
          expect(await server.receiveBytes(), first);
          final ack = await server.receive();
          expect(ack.tag, 'ack');
          expect(saved, hasLength(savesBefore), reason: 'no new key');
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
            reason: 'a resend is not a new try',
          );
        });

        test('a receipt that failed to send goes out at the next login with '
            'the key it was built with', () async {
          var server = await quietLogin();
          server.socket.failNextSend = const SocketClosed();
          await server.send(c0());
          await untilEnded();
          final held = session().credentials.oneTimePreKeys;
          final probe = await nextFreshId(held);
          final given = PreKeyId.parse(probe.value - 1)!;
          expect(held.givenAt(given), isNotNull);

          server = await loginAgain();
          await server.send(c0());
          final receipt = await server.receive();
          expect(receipt.tag, 'receipt');
          expect(keyIdOf(receipt), given.value);
          expect((await server.receive()).tag, 'ack');
        });

        test('the twin: a new record (a new process) makes a new try with a '
            'new key', () async {
          var server = await quietLogin();
          server.socket
            ..failNextSend = const SocketClosed()
            ..sendsBeforeFailing = 1;
          await server.send(c0());
          expect(await next(), retried('m5', 2));
          final first = keyIdOf(await server.receive());
          await untilEnded();

          server = await loginAgain(using: RetryReceiptRecords());
          await server.send(c0());
          expect(await next(), retried('m5', 2));
          expect(keyIdOf(await server.receive()), isNot(first));
        });

        test('at the limit with a failed ack: no abandon; at the next login, '
            'exactly one once the ack goes out; the same copy again is only '
            'acked', () async {
          final atLimit = _message('m5', _ownPhone, [
            _Fake.badMac,
          ], retryCount: 4);
          var server = await quietLogin();
          server.socket.failNextSend = const SocketClosed();
          await server.send(atLimit);
          final ended = await untilEnded();
          expect(ended.whereType<MessageAbandoned>(), isEmpty);

          server = await loginAgain();
          await server.send(atLimit);
          expect(
            await next(),
            isA<MessageAbandoned>().having(
              (e) => e.reason,
              'reason',
              isA<RetriesSpent>().having((r) => r.retries, 'retries', 4),
            ),
          );
          expect((await server.receive()).tag, 'ack');
          await server.send(atLimit);
          expect((await server.receive()).tag, 'ack');
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
            reason: 'abandoned once only',
          );
        });

        test('an abandon that went out is not reported again when its copy '
            'comes back at the next login', () async {
          final atLimit = _message('m5', _ownPhone, [
            _Fake.badMac,
          ], retryCount: 4);
          var server = await quietLogin();
          await server.send(atLimit);
          expect(await next(), isA<MessageAbandoned>());
          expect((await server.receive()).tag, 'ack');
          await session().close();
          await untilEnded();

          server = await loginAgain();
          await server.send(atLimit);
          expect((await server.receive()).tag, 'ack', reason: 'sent again');
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(
            await next(),
            isA<MessageReceipted>().having((e) => e.id, 'id', 'm7'),
            reason: 'abandoned once only',
          );
        });

        test('a connection that fails to open frees the record', () async {
          await expectLater(
            LinkedSession.start(
              credentials: credentials,
              save: (_) async {},
              open: (_) async => throw const SocketException('refused'),
              sleep: _never,
              retryRecords: records,
            ),
            throwsA(isA<SocketException>()),
          );
          await quietLogin();
        });

        test("an unconfirmed entry from the last connection retires after "
            "this connection's offline marker and the grace", () async {
          final naps = StreamController<Completer<void>>();
          final napping = StreamIterator(naps.stream);
          var now = DateTime.utc(2026, 12, 5, 4);
          Future<ServerSide> login() async {
            final server = await startReceiving(
              records: records,
              sleep: (_) {
                final nap = Completer<void>();
                naps.add(nap);
                return nap.future;
              },
              clock: () => now,
            );
            await expectIq(server, 'encrypt', 'get');
            return server;
          }

          var server = await login();
          expect(await napping.moveNext(), isTrue);
          await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
          expect(await next(), retried('m5', 1));
          await retryAndAck(server, 'm5');
          await session().close();
          await untilEnded();

          credentials = session().credentials;
          server = await login();
          expect(await napping.moveNext(), isTrue);
          final nap = napping.current;
          await server.send(
            Node(
              'ib',
              content: ChildrenContent([
                Node('offline', attributes: {'count': const TextValue('0')}),
              ]),
            ),
          );
          expect(await next(), isA<OfflineQueueSent>());
          now = now.add(const Duration(minutes: 61));
          nap.complete();
          final ping = await expectIq(server, 'w:p', 'get');
          await server.send(_result(ping));
          expect(await napping.moveNext(), isTrue);
          await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
          expect(
            await next(),
            retried('m5', 1),
            reason: 'retired, so the old copy starts again',
          );
          await napping.cancel();
        });

        test('a message refused on its first copy, whose negative ack '
            'failed, keeps nothing, so the next login refuses it again '
            'rather than receipting it', () async {
          final refused = _message('m5', _ownPhone, [
            _Fake.notProtobuf,
          ], type: 'text');
          var server = await quietLogin();
          server.socket.failNextSend = const SocketClosed();
          await server.send(refused);
          await untilEnded();
          expect(
            log,
            isEmpty,
            reason:
                'a session kept here would make the next copy a '
                'duplicate, which is receipted as delivered',
          );

          server = await loginAgain();
          await server.send(refused);
          expect(await next(), isA<MessageRefused>());
          final answer = await server.receive();
          expect(answer.tag, 'ack');
          expect(_text(answer, 'error'), '491');
        });

        test('a second start with a held record fails before it '
            'connects', () async {
          await quietLogin();
          var opened = 0;
          await expectLater(
            LinkedSession.start(
              credentials: credentials,
              save: (_) async {},
              open: (payload) {
                opened++;
                return whatsApp.open(credentials.keys.noiseKey, payload);
              },
              sleep: _never,
              retryRecords: records,
            ),
            throwsStateError,
          );
          expect(opened, 0);
        });

        test('a full record leaves a new message on the server, sending '
            'nothing for it', () async {
          final server = await quietLogin(
            using: RetryReceiptRecords(capacity: 1),
          );
          await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
          expect(await next(), retried('m5', 1));
          await retryAndAck(server, 'm5');
          await server.send(_message('m6', _ownPhone, [_Fake.badMac]));
          expect(
            await next(),
            isA<MessageNotRead>()
                .having((e) => e.id, 'id', 'm6')
                .having(
                  (e) => e.reason,
                  'reason',
                  NotReadReason.retryRecordFull,
                ),
          );
          await server.send(_message('m7', _ownPhone, [_Fake.protocol]));
          expect(await next(), isA<MessageReceipted>());
          await expectReceiptFor(server, 'm7');
        });
      });

      test('an answered ping confirms an entry, which retires an hour '
          'later', () async {
        final naps = StreamController<Completer<void>>();
        final napping = StreamIterator(naps.stream);
        Future<Completer<void>> nextNap() async {
          expect(await napping.moveNext(), isTrue);
          return napping.current;
        }

        var now = DateTime.utc(2026, 12, 5, 4);
        final server = await startReceiving(
          sleep: (_) {
            final nap = Completer<void>();
            naps.add(nap);
            return nap.future;
          },
          clock: () => now,
        );
        await expectIq(server, 'encrypt', 'get');
        final firstNap = await nextNap();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(await next(), retried('m5', 1));
        await retryAndAck(server, 'm5');

        Future<void> ping(Completer<void> nap) async {
          nap.complete();
          final request = await expectIq(server, 'w:p', 'get');
          await server.send(_result(request));
        }

        await ping(firstNap);
        final secondNap = await nextNap();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect((await server.receive()).tag, 'ack', reason: 'still held');

        now = now.add(const Duration(minutes: 61));
        await ping(secondNap);
        await nextNap();
        await server.send(_message('m5', _ownPhone, [_Fake.badMac]));
        expect(
          await next(),
          retried('m5', 1),
          reason: 'retired, so the copy starts again as after a restart',
        );
        await napping.cancel();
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
          testSender,
          now.subtract(givenKeyLife),
        );
        final (withBoth, young) = await giveKey(
          withOld,
          testSender,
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
        var held = session().credentials.oneTimePreKeys;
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
        held = session().credentials.oneTimePreKeys;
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
              .having((e) => e.id, 'id', 'm9')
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
              .having((e) => e.id, 'id', 'm9e')
              .having((e) => e.error, 'error', isA<StateError>()),
        );
        expect(saved, isEmpty);
        await server.send(_message('m9e', _ownPhone, [_Fake.preKey]));
        expect(await next(), isA<OneTimePreKeyUsed>());
        expect(await next(), isA<MessageReceipted>());
        await expectReceiptFor(server, 'm9e');
      },
    );

    test('an Error from a store ends the session, reported first', () async {
      final server = await startReceiving(
        using: (
          sessions: _BrokenSessions(),
          senderKeys: senderKeys,
          deliver: (message) async {},
        ),
      );
      await server.send(_message('m9s', _ownPhone, [_Fake.preKey]));
      expect(
        await next(),
        isA<SessionFailed>().having((e) => e.error, 'error', isA<StateError>()),
      );
      expect(await next(), isA<SessionEnded>());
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
            .having((e) => e.receipt.messageIds, 'ids', ['r1'])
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

    group('in a group', () {
      final friendAddress = SignalAddress.of(_friend).toString();

      TypeMatcher<MessageReceipted> receipted(
        String id, {
        int parts = 1,
        int again = 0,
      }) => isA<MessageReceipted>()
          .having((e) => e.id, 'id', id)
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
              .having((e) => e.id, 'id', 'g1')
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
          isA<SessionTrouble>().having(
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
}) => Node(
  'message',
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
