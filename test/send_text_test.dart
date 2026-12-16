// Client.sendText and sendGroupText against a fake server: the device lookup, the
// pre-key bundles for devices with no session, one part per device that
// each device's own Signal receiver opens, sessions saved before the
// stanza goes out, and every way the server's ack can answer. Also the
// peer message that asks this account's phone for a message this device
// could not read, opened by the phone's own Signal receiver, and the
// phone's answer to it.
import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/crypto/xeddsa.dart';
import 'package:whatsapp_client/src/pairing/device_credentials.dart';
import 'package:whatsapp_client/src/pairing/account.dart';
import 'package:whatsapp_client/src/pairing/pairing_stanzas.dart';
import 'package:whatsapp_client/src/proto/waAdv/WAAdv.pb.dart';
import 'package:whatsapp_client/src/proto/waCommon/WACommon.pb.dart';
import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:whatsapp_client/src/proto/waWeb/WAWebProtobufsWeb.pb.dart';
import 'package:whatsapp_client/src/client/incoming_message.dart';
import 'package:whatsapp_client/src/client/client.dart';
import 'package:whatsapp_client/src/client/message_plaintext.dart';
import 'package:whatsapp_client/src/client/part_decryption.dart';
import 'package:whatsapp_client/src/client/received_message.dart';
import 'package:whatsapp_client/src/client/recently_sent.dart';
import 'package:whatsapp_client/src/client/incoming_retry_receipt.dart';
import 'package:whatsapp_client/src/client/message_ids.dart';
import 'package:whatsapp_client/src/client/user_sync_stanzas.dart';
import 'package:whatsapp_client/src/signal/key_agreement.dart';
import 'package:whatsapp_client/src/signal/sender_key_files.dart';
import 'package:whatsapp_client/src/signal/sender_keys.dart';
import 'package:whatsapp_client/src/signal/signal_address.dart';
import 'package:whatsapp_client/src/signal/one_time_pre_keys.dart';
import 'package:whatsapp_client/src/signal/signal_decrypter.dart';
import 'package:whatsapp_client/src/signal/signal_encrypter.dart';
import 'package:whatsapp_client/src/signal/signal_session.dart';
import 'package:whatsapp_client/src/signal/signal_session_files.dart';
import 'package:whatsapp_client/src/signal/signal_wire.dart';
import 'package:test/test.dart';

import 'support/fake_whatsapp_server.dart';
import 'support/own_sender_keys_in_memory.dart';
import 'support/pair_success_fixture.dart';
import 'support/pre_key_stores.dart';

const _chat = UserAtServerJid('100000000000009', JidServer.lid);
const _ownLid = UserAtServerJid('100000000000004', JidServer.lid);
final _thisDevice = DeviceJid(_ownLid.user, JidDomain.lid, 4);

Account _account() => Account(
  phoneNumberJid: DeviceJid('61400000000', JidDomain.whatsapp, 4),
  lid: _thisDevice,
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

Node _result(Node request, [List<Node> children = const []]) => Node(
  'iq',
  attributes: {
    'from': const JidValue(serverJid),
    'id': TextValue(_text(request, 'id')!),
    'type': const TextValue('result'),
  },
  content: children.isEmpty ? null : ChildrenContent(children),
);

Node _children(String tag, List<Node> children) =>
    Node(tag, content: ChildrenContent(children));

Node _bytes(String tag, List<int> bytes) =>
    Node(tag, content: BytesContent(Uint8List.fromList(bytes)));

List<int> _threeBytes(int id) => [id >> 16 & 0xff, id >> 8 & 0xff, id & 0xff];

/// Another device: its keys, the bundle the server gives out for it, and
/// the Signal receiver that opens what was sent to it.
final class _Device {
  _Device._(this.jid, this.identity, this.signedPreKey, this.oneTime);

  final DeviceJid jid;
  final IdentityKeyPair identity;
  final X25519KeyPair signedPreKey;
  final X25519KeyPair oneTime;
  static const signedPreKeyId = 1;
  static const oneTimeId = 31;

  static Future<_Device> make(String user, int device) async => _Device._(
    DeviceJid(user, JidDomain.lid, device),
    await IdentityKeyPair.generate(),
    await X25519KeyPair.generate(),
    await X25519KeyPair.generate(),
  );

  late final SignalDecrypter _decrypter = SignalDecrypter(
    identity: identity,
    signedPreKeyId: signedPreKeyId,
    signedPreKey: signedPreKey,
    oneTimePreKey: (id) async => id.value == oneTimeId ? oneTime : null,
  );
  SessionRecord? _session;

  Future<Node> bundle() async => _children('user', [
    _bytes('registration', [0, 0, 0x30, 0x39]),
    _bytes('identity', identity.publicKey),
    _children('key', [
      _bytes('id', _threeBytes(oneTimeId)),
      _bytes('value', oneTime.publicKey),
    ]),
    _children('skey', [
      _bytes('id', _threeBytes(signedPreKeyId)),
      _bytes('value', signedPreKey.publicKey),
      _bytes(
        'signature',
        await identity.sign(publicKeyToWire(signedPreKey.publicKey)),
      ),
    ]),
  ]).withJid(jid);

  /// The message in [enc], decrypted as this device would.
  Future<e2e.Message> open(Node enc) async {
    final kind = _text(enc, 'type') == 'pkmsg'
        ? EncryptionKind.preKeyMessage
        : EncryptionKind.message;
    final bytes = (enc.content! as BytesContent).bytes;
    final decrypted = await decryptPart(
      _decrypter,
      _session,
      EncryptedPart(kind, 2, bytes),
    );
    _session = decrypted.session;
    return e2e.Message.fromBuffer(unpadPlaintext(decrypted.plaintext, 2)!);
  }
}

extension on Node {
  Node withJid(Jid jid) => Node(
    tag,
    attributes: {...attributes, 'jid': JidValue(jid)},
    content: content,
  );
}

/// The usync reply listing [devices] under [user].
Node _usyncUser(UserAtServerJid user, List<int> devices) => Node(
  'user',
  attributes: {'jid': JidValue(user)},
  content: ChildrenContent([
    _children('devices', [
      _children('device-list', [
        for (final id in devices)
          Node('device', attributes: {'id': TextValue('$id')}),
      ]),
    ]),
  ]),
);

Node _ack(String id, {String? phash, String? error, String t = '1795442800'}) =>
    Node(
      'ack',
      attributes: {
        'class': const TextValue('message'),
        'id': TextValue(id),
        'from': const JidValue(_chat),
        't': TextValue(t),
        'phash': ?(phash == null ? null : TextValue(phash)),
        'error': ?(error == null ? null : TextValue(error)),
      },
    );

/// Sessions in memory, noting each save in [log].
final class _Sessions implements SignalSessionStore {
  _Sessions(this.log);

  final List<String> log;
  final Map<SignalAddress, SessionRecord> held = {};

  /// When set, each save waits for it before it lands.
  Completer<void>? holdSaves;

  @override
  Future<SessionRecord?> load(SignalAddress address) async => held[address];

  @override
  Future<void> save(SignalAddress address, SessionRecord session) async {
    await holdSaves?.future;
    log.add('session $address');
    held[address] = session;
  }
}

final class _NoSenderKeys implements SenderKeyStore {
  @override
  Future<SenderKeyRecord> load(SenderKeyName name) async =>
      SenderKeyRecord.empty;

  @override
  Future<void> save(SenderKeyName name, SenderKeyRecord record) async {}
}

Future<void> _never(Duration _) => Completer<void>().future;

void main() {
  late FakeWhatsApp whatsApp;
  late DeviceCredentials credentials;
  late List<String> log;
  late List<ReceivedMessage> delivered;

  /// Thrown by `deliver`, once, when set.
  Exception? deliverFails;
  late _Sessions sessions;
  late OwnSenderKeysInMemory ownSenderKeys;
  late StreamIterator<ClientEvent> events;
  late _Device theirPhone;
  late _Device theirLaptop;
  late _Device ourPhone;
  Client? started;
  Client client() => started!;

  setUp(() async {
    whatsApp = FakeWhatsApp(await IdentityKeyPair.generate());
    credentials = DeviceCredentials(
      await fixtureKeys(),
      account: _account(),
    ).withOneTimePreKeys(await uploadedKeys(10));
    log = [];
    delivered = [];
    deliverFails = null;
    sessions = _Sessions(log);
    ownSenderKeys = OwnSenderKeysInMemory(log);
    theirPhone = await _Device.make(_chat.user, 0);
    theirLaptop = await _Device.make(_chat.user, 9);
    ourPhone = await _Device.make(_ownLid.user, 0);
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

  Future<Node> expectIq(ServerSide server, String xmlns, String type) async {
    final node = await server.receive();
    expect(node.tag, 'iq');
    expect(_text(node, 'xmlns'), xmlns);
    expect(_text(node, 'type'), type);
    return node;
  }

  /// A stocked, active client whose post-login iqs are answered.
  Future<ServerSide> loggedIn({
    PartDecrypter? decrypt,
    bool askPhoneToResend = false,
  }) async {
    final keys = credentials.keys;
    final starting = Client.start(
      credentials: credentials,
      save: (_) async {},
      receiver: (
        sessions: sessions,
        senderKeys: _NoSenderKeys(),
        ownSenderKeys: ownSenderKeys,
        deliver: (message) async {
          if (deliverFails case final failure?) {
            deliverFails = null;
            throw failure;
          }
          log.add('deliver ${message.id}');
          delivered.add(message);
        },
      ),
      decrypt: decrypt,
      open: (payload) => whatsApp.open(keys.noiseKey, payload),
      sleep: _never,
      random: Random(7),
      clock: () => DateTime.utc(2026, 11, 28, 8),
      askPhoneToResend: askPhoneToResend,
    );
    final server = await whatsApp.nextServer();
    started = await starting;
    events = StreamIterator(client().events);
    await server.send(Node('success', attributes: {'t': const TextValue('1')}));
    expect(await next(), isA<LoggedIn>());
    final count = await expectIq(server, 'encrypt', 'get');
    await server.send(
      _result(count, [
        Node('count', attributes: {'value': const TextValue('10')}),
      ]),
    );
    expect(await next(), isA<PreKeysCounted>());
    final active = await expectIq(server, 'passive', 'set');
    await server.send(_result(active));
    expect(await next(), isA<MarkedActive>());
    return server;
  }

  /// Answers the usync with both users' devices, this one among ours.
  Future<void> answerLookup(ServerSide server) async {
    final request = await expectIq(server, 'usync', 'get');
    expect(
      [
        for (final user in request.child('usync')!.child('list')!.children)
          user.attributes['jid'],
      ],
      const [JidValue(_chat), JidValue(_ownLid)],
    );
    await server.send(
      _result(request, [
        _children('usync', [
          _children('list', [
            _usyncUser(_chat, [0, 9]),
            _usyncUser(_ownLid, [0, 4]),
          ]),
        ]),
      ]),
    );
  }

  /// Answers the bundle fetch, which must ask for exactly [devices].
  Future<void> answerBundles(ServerSide server, List<_Device> devices) async {
    final request = await expectIq(server, 'encrypt', 'get');
    expect(
      [
        for (final user in request.child('key')!.children)
          user.attributes['jid'],
      ],
      [for (final device in devices) JidValue(device.jid.addressed)],
    );
    await server.send(
      _result(request, [
        _children('list', [
          for (final device in devices) await device.bundle(),
        ]),
      ]),
    );
  }

  /// The `<enc>` addressed to [device] in [stanza].
  Node encFor(Node stanza, _Device device) => stanza
      .child('participants')!
      .children
      .singleWhere(
        (to) => to.attributes['jid'] == JidValue(device.jid.addressed),
      )
      .child('enc')!;

  String expectedHash() => participantListHash([
    theirPhone.jid,
    theirLaptop.jid,
    ourPhone.jid,
    _thisDevice,
  ]);

  test('a first message starts a session with every other device, saves '
      'them, and each device opens its part', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);

    final stanza = await server.receive();
    expect(stanza.tag, 'message');
    expect(log, [
      'session ${SignalAddress.of(theirPhone.jid)}',
      'session ${SignalAddress.of(theirLaptop.jid)}',
      'session ${SignalAddress.of(ourPhone.jid)}',
    ], reason: 'every session is saved before the stanza goes out');
    final id = _text(stanza, 'id')!;
    expect(id, matches(RegExp(r'^3EB0[0-9A-F]{18}$')));
    expect(stanza.attributes['to'], const JidValue(_chat));
    expect(stanza.child('participants')!.children, hasLength(3));
    expect(stanza.child('device-identity'), isNotNull);

    for (final device in [theirPhone, theirLaptop]) {
      final enc = encFor(stanza, device);
      expect(_text(enc, 'type'), 'pkmsg');
      expect((await device.open(enc)).conversation, 'hello');
    }
    final own = await ourPhone.open(encFor(stanza, ourPhone));
    expect(own.deviceSentMessage.destinationJID, '$_chat');
    expect(own.deviceSentMessage.message.conversation, 'hello');

    await server.send(_ack(id, phash: expectedHash()));
    final sent = await sending;
    expect(sent.id.value, id);
    expect(sent.at, DateTime.utc(2026, 11, 23, 14, 6, 40));
    expect(sent.reached, [theirPhone.jid, theirLaptop.jid, ourPhone.jid]);
    expect(sent.missed, isEmpty);
    expect(sent.deviceListCurrent, isTrue);
  });

  test('a second message reuses the saved sessions and fetches no '
      'bundles', () async {
    final server = await loggedIn();
    final first = client().sendText(_chat, 'one');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    final one = await server.receive();
    for (final device in [theirPhone, theirLaptop, ourPhone]) {
      await device.open(encFor(one, device));
    }
    await server.send(_ack(_text(one, 'id')!));
    await first;

    final second = client().sendText(_chat, 'two');
    await answerLookup(server);
    final two = await server.receive();
    expect(two.tag, 'message', reason: 'no bundle fetch in between');
    expect(_text(two, 'id'), isNot(_text(one, 'id')));
    expect(
      (await theirLaptop.open(encFor(two, theirLaptop))).conversation,
      'two',
    );
    await server.send(_ack(_text(two, 'id')!));
    expect((await second).reached, hasLength(3));
  });

  test('a device whose bundle is refused is left out, the rest are '
      'sent to', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    final request = await expectIq(server, 'encrypt', 'get');
    await server.send(
      _result(request, [
        _children('list', [
          await theirPhone.bundle(),
          _children('user', [Node('error')]).withJid(theirLaptop.jid),
          await ourPhone.bundle(),
        ]),
      ]),
    );
    final stanza = await server.receive();
    expect(stanza.child('participants')!.children, hasLength(2));
    expect(sessions.held[SignalAddress.of(theirLaptop.jid)], isNull);
    await server.send(_ack(_text(stanza, 'id')!, phash: expectedHash()));
    final sent = await sending;
    expect(sent.reached, [theirPhone.jid, ourPhone.jid]);
    expect(sent.missed.single.device, theirLaptop.jid);
    expect(sent.missed.single.why, startsWith('serverError'));
  });

  test(
    'a refused bundle fetch leaves out every device that needed one',
    () async {
      final server = await loggedIn();
      final sending = client().sendText(_chat, 'hello');
      await answerLookup(server);
      final request = await expectIq(server, 'encrypt', 'get');
      await server.send(
        Node(
          'iq',
          attributes: {
            'from': const JidValue(serverJid),
            'id': TextValue(_text(request, 'id')!),
            'type': const TextValue('error'),
          },
        ),
      );
      expect(
        await next(),
        isA<ClientTrouble>().having(
          (e) => e.doing,
          'doing',
          contains('bundle'),
        ),
      );
      await expectLater(
        sending,
        throwsA(
          isA<MessageNotSent>().having(
            (e) => e.failure,
            'failure',
            SendFailure.noDevices,
          ),
        ),
      );
      expect(log, isEmpty, reason: 'no session stepped for a message not sent');
    },
  );

  test('an ack with an error code is a refusal', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    final stanza = await server.receive();
    await server.send(_ack(_text(stanza, 'id')!, error: '479'));
    await expectLater(
      sending,
      throwsA(
        isA<MessageNotSent>()
            .having((e) => e.failure, 'failure', SendFailure.refused)
            .having((e) => e.detail, 'detail', contains('479')),
      ),
    );
  });

  test('an ack with another participant hash says the device list is '
      'stale', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    final stanza = await server.receive();
    await server.send(_ack(_text(stanza, 'id')!, phash: '2:AAAAAAAA'));
    expect((await sending).deviceListCurrent, isFalse);
  });

  test('an ack for another id is not taken as this one', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    final stanza = await server.receive();
    await server.send(_ack('3EB0000000000000000000', error: '500'));
    expect(await next(), isA<NodeUnhandled>());
    await server.send(_ack(_text(stanza, 'id')!));
    expect((await sending).reached, hasLength(3));
  });

  test('a connection that ends before the ack fails the send', () async {
    final server = await loggedIn();
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    await server.receive();
    await server.socket.close();
    await expectLater(
      sending,
      throwsA(
        isA<MessageNotSent>().having(
          (e) => e.failure,
          'failure',
          SendFailure.connectionEnded,
        ),
      ),
    );
  });

  test('a message that arrives while a send steps sessions waits for the '
      'send to save them', () async {
    final server = await loggedIn(
      decrypt: (session, part) async => (
        plaintext: Uint8List.fromList([
          ...(e2e.Message()..conversation = 'hi').writeToBuffer(),
          1,
        ]),
        session: session!,
        usedPreKey: null,
      ),
    );
    final sending = client().sendText(_chat, 'hello');
    await answerLookup(server);
    sessions.holdSaves = Completer();
    await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
    await pumpEventQueue();
    await server.send(
      Node(
        'message',
        attributes: {
          'from': JidValue(theirLaptop.jid),
          'type': const TextValue('text'),
          'id': const TextValue('in1'),
          't': const TextValue('1795442775'),
        },
        content: ChildrenContent([
          Node(
            'enc',
            attributes: {
              'v': const TextValue('2'),
              'type': const TextValue('msg'),
            },
            content: BytesContent(Uint8List.fromList([0])),
          ),
        ]),
      ),
    );
    await pumpEventQueue();
    expect(log, isEmpty, reason: 'the receive waits while the send saves');

    sessions.holdSaves!.complete();
    final stanza = await server.receive();
    expect(stanza.tag, 'message');
    final laptop = 'session ${SignalAddress.of(theirLaptop.jid)}';
    final receipt = await server.receive();
    expect(receipt.tag, 'receipt');
    expect(log, [
      'session ${SignalAddress.of(theirPhone.jid)}',
      laptop,
      'session ${SignalAddress.of(ourPhone.jid)}',
      'deliver in1',
      laptop,
    ], reason: 'read in the session the send left, after it was saved');
    await server.send(_ack(_text(stanza, 'id')!));
    await sending;
  });

  test('only a LID is a chat', () async {
    await loggedIn();
    expect(
      () => client().sendText(
        const UserAtServerJid('61400000001', JidServer.user),
        'hello',
      ),
      throwsArgumentError,
    );
  });

  group('to a group', () {
    const group = UserAtServerJid('120363000000000000', JidServer.group);

    /// Answers the member lookup: the other person and this account.
    Future<void> answerMembers(
      ServerSide server, {
      String addressing = 'lid',
    }) async {
      final request = await expectIq(server, 'w:g2', 'get');
      expect(request.attributes['to'], const JidValue(group));
      await server.send(
        _result(request, [
          Node(
            'group',
            attributes: {'addressing_mode': TextValue(addressing)},
            content: ChildrenContent([
              for (final user in [_chat, _ownLid])
                Node('participant', attributes: {'jid': JidValue(user)}),
            ]),
          ),
        ]),
      );
    }

    /// The sender key [stanza] hands [device].
    Future<SenderKeyDistribution> keyFor(Node stanza, _Device device) async {
      final message = await device.open(encFor(stanza, device));
      final given = message.senderKeyDistributionMessage;
      expect(given.groupID, '$group');
      return SenderKeyDistribution.parse(
        given.axolotlSenderKeyDistributionMessage,
      )!;
    }

    /// The group text in [stanza], read with what [record] holds.
    Future<String> textIn(Node stanza, SenderKeyRecord record) async {
      final enc = stanza.child('enc')!;
      expect(_text(enc, 'type'), 'skmsg');
      final bytes = (enc.content! as BytesContent).bytes;
      final read = await record.decrypt(SenderKeyMessage.parse(bytes)!);
      return e2e.Message.fromBuffer(unpadPlaintext(read.plaintext, 2)!)
          .conversation;
    }

    /// Sends [text], with sessions already started, and returns its stanza.
    Future<Node> sendAgain(ServerSide server, String text) async {
      final sending = client().sendGroupText(group, text);
      await answerMembers(server);
      await answerLookup(server);
      final stanza = await server.receive();
      expect(stanza.tag, 'message', reason: 'no bundle fetch in between');
      await server.send(_ack(_text(stanza, 'id')!));
      await sending;
      return stanza;
    }

    test('a first message makes a key, saves it and every session, and '
        'each device is handed the key that opens the text', () async {
      final server = await loggedIn();
      final sending = client().sendGroupText(group, 'hello all');
      await answerMembers(server);
      await answerLookup(server);
      await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
      final stanza = await server.receive();
      expect(log, [
        'own sender key ${SignalAddress.of(_thisDevice)} in $group',
        'session ${SignalAddress.of(theirPhone.jid)}',
        'session ${SignalAddress.of(theirLaptop.jid)}',
        'session ${SignalAddress.of(ourPhone.jid)}',
      ], reason: 'all saved before the stanza goes out');
      expect(stanza.attributes['to'], const JidValue(group));
      expect(_text(stanza, 'addressing_mode'), 'lid');
      expect(_text(stanza, 'phash'), expectedHash());
      expect(stanza.child('participants')!.children, hasLength(3));
      expect(stanza.child('device-identity'), isNotNull);
      for (final device in [theirPhone, theirLaptop, ourPhone]) {
        final record = SenderKeyRecord.empty.withDistribution(
          await keyFor(stanza, device),
        );
        expect(await textIn(stanza, record), 'hello all');
      }

      await server.send(_ack(_text(stanza, 'id')!, phash: expectedHash()));
      final sent = await sending;
      expect(sent.id.value, _text(stanza, 'id'));
      expect(sent.reached, [theirPhone.jid, theirLaptop.jid, ourPhone.jid]);
      expect(sent.missed, isEmpty);
      expect(sent.deviceListCurrent, isTrue);
    });

    test('a second message moves the same key on and hands it out '
        'again', () async {
      final server = await loggedIn();
      final sending = client().sendGroupText(group, 'one');
      await answerMembers(server);
      await answerLookup(server);
      await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
      final one = await server.receive();
      await server.send(_ack(_text(one, 'id')!));
      await sending;
      final two = await sendAgain(server, 'two');

      final first = await keyFor(one, theirPhone);
      final again = await keyFor(two, theirPhone);
      expect(again.keyId, first.keyId);
      expect((first.iteration, again.iteration), (0, 1));
      final held = SenderKeyRecord.empty.withDistribution(first);
      expect(await textIn(one, held), 'one');
      expect(await textIn(two, held.withDistribution(again)), 'two');
      // A device that joined in between reads only what follows.
      final joined = SenderKeyRecord.empty.withDistribution(again);
      expect(await textIn(two, joined), 'two');
      await expectLater(
        textIn(one, joined),
        throwsA(isA<SignalDecryptException>()),
      );
    });

    test('a group addressed by phone number is refused before anything '
        'is looked up or saved', () async {
      final server = await loggedIn();
      final sending = client().sendGroupText(group, 'hello');
      await answerMembers(server, addressing: 'pn');
      await expectLater(
        sending,
        throwsA(
          isA<MessageNotSent>().having(
            (e) => e.failure,
            'failure',
            SendFailure.addressedByPhoneNumber,
          ),
        ),
      );
      expect(log, isEmpty);
    });

    test('when no device can be given the key, nothing is sent or '
        'saved', () async {
      final server = await loggedIn();
      final sending = client().sendGroupText(group, 'hello');
      await answerMembers(server);
      await answerLookup(server);
      final request = await expectIq(server, 'encrypt', 'get');
      await server.send(_result(request, [_children('list', [])]));
      await expectLater(
        sending,
        throwsA(
          isA<MessageNotSent>().having(
            (e) => e.failure,
            'failure',
            SendFailure.noDevices,
          ),
        ),
      );
      expect(log, isEmpty);
    });

    test('only a group is a group', () async {
      await loggedIn();
      for (final chat in [
        _chat,
        const UserAtServerJid('status', JidServer.broadcast),
      ]) {
        await expectLater(
          client().sendGroupText(chat, 'hello'),
          throwsArgumentError,
          reason: '$chat',
        );
      }
    });
  });

  group('asked for a message again', () {
    const group = UserAtServerJid('120363000000000000', JidServer.group);

    /// Sends 'hello' to [_chat] and returns its stanza, each device having
    /// opened its part.
    Future<Node> sendHello(ServerSide server) async {
      final sending = client().sendText(_chat, 'hello');
      await answerLookup(server);
      await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
      final stanza = await server.receive();
      await server.send(_ack(_text(stanza, 'id')!));
      await sending;
      for (final device in [theirPhone, theirLaptop, ourPhone]) {
        await device.open(encFor(stanza, device));
      }
      return stanza;
    }

    /// The retry receipt for message [id]: try [count], from [from], with
    /// [keysOf]'s keys when given.
    Future<Node> retry(
      String id, {
      required Jid from,
      int count = 1,
      _Device? keysOf,
      Map<String, NodeValue> more = const {},
    }) async {
      final bundle = (await keysOf?.bundle())?.children ?? const [];
      return Node(
        'receipt',
        attributes: {
          'from': JidValue(from),
          'id': TextValue(id),
          'type': const TextValue('retry'),
          ...more,
        },
        content: ChildrenContent([
          Node(
            'retry',
            attributes: {
              'count': TextValue('$count'),
              'id': TextValue(id),
              't': const TextValue('1795442800'),
              'v': const TextValue('1'),
            },
          ),
          _bytes('registration', [0, 0, 0x30, 0x39]),
          if (bundle.isNotEmpty)
            _children('keys', [
              for (final child in bundle)
                if (child.tag != 'registration') child,
            ]),
        ]),
      );
    }

    Future<void> expectAck(ServerSide server, String id) async {
      final ack = await server.receive();
      expect(ack.tag, 'ack');
      expect(_text(ack, 'class'), 'receipt');
      expect(_text(ack, 'type'), 'retry');
      expect(_text(ack, 'id'), id);
    }

    Matcher resent(_Device device, {required bool newSession, int tries = 1}) =>
        isA<MessageResent>()
            .having((e) => e.device, 'device', device.jid)
            .having((e) => e.tries, 'tries', tries)
            .having((e) => e.newSession, 'newSession', newSession);

    Matcher notResent(String why) => isA<ClientTrouble>().having(
      (e) => '${e.error}',
      'error',
      contains(why),
    );

    test('it goes again in the session there is, to that device alone, '
        'and then the receipt is acked', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      log.clear();
      await server.send(await retry(id, from: theirLaptop.jid));
      final stanza = await server.receive();
      expect(stanza.tag, 'message');
      expect(stanza.attributes, {
        'to': JidValue(theirLaptop.jid),
        'type': const TextValue('text'),
        'id': TextValue(id),
        't': const TextValue('1795442800'),
        'device_fanout': const TextValue('false'),
      });
      expect(log, ['session ${SignalAddress.of(theirLaptop.jid)}']);
      final enc = stanza.child('enc')!;
      expect(_text(enc, 'count'), '1');
      expect((await theirLaptop.open(enc)).conversation, 'hello');
      await expectAck(server, id);
      expect(await next(), resent(theirLaptop, newSession: false));
    });

    test('keys in the receipt start a new session, and a new identity is '
        'reported', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      final reinstalled = await _Device.make(_chat.user, 9);
      await server.send(
        await retry(id, from: reinstalled.jid, count: 2, keysOf: reinstalled),
      );
      final stanza = await server.receive();
      final enc = stanza.child('enc')!;
      expect(_text(enc, 'type'), 'pkmsg');
      expect(_text(enc, 'count'), '2');
      expect(stanza.child('device-identity'), isNotNull);
      expect((await reinstalled.open(enc)).conversation, 'hello');
      await expectAck(server, id);
      expect(
        await next(),
        isA<IdentityChanged>().having(
          (e) => e.device,
          'device',
          theirLaptop.jid,
        ),
      );
      expect(await next(), resent(reinstalled, newSession: true, tries: 2));
    });

    test('a session that has gone wrong here is replaced, so the device '
        'reads the message in the end', () async {
      final server = await loggedIn();
      await sendHello(server);
      final address = SignalAddress.of(theirLaptop.jid)!;
      final held = sessions.held[address]!.toJson();
      final current = held.object('current');
      sessions.held[address] = await SessionRecord.fromJson(
        held.withFields({
          'current': current.withFields({
            'senderChain': current.object('senderChain').withFields({
              'key': base64.encode(List.filled(32, 7)),
            }),
          }),
        }),
      );
      final unreadable = throwsA(
        isA<SignalDecryptException>().having(
          (e) => e.failure,
          'failure',
          DecryptFailure.badMac,
        ),
      );

      final sending = client().sendText(_chat, 'again');
      await answerLookup(server);
      final stanza = await server.receive();
      final id = _text(stanza, 'id')!;
      await server.send(_ack(id));
      await sending;
      await expectLater(
        theirLaptop.open(encFor(stanza, theirLaptop)),
        unreadable,
      );
      expect(
        (await theirPhone.open(encFor(stanza, theirPhone))).conversation,
        'again',
      );

      await server.send(await retry(id, from: theirLaptop.jid));
      final first = await server.receive();
      await expectLater(
        theirLaptop.open(first.child('enc')!),
        unreadable,
        reason: 'no keys came, so it went in the same session',
      );
      await expectAck(server, id);
      await server.send(
        await retry(id, from: theirLaptop.jid, count: 2, keysOf: theirLaptop),
      );
      final second = await server.receive();
      expect(
        (await theirLaptop.open(second.child('enc')!)).conversation,
        'again',
      );
      await expectAck(server, id);
    });

    test('our own phone gets it wrapped with where it went', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      await server.send(
        await retry(
          id,
          from: ourPhone.jid,
          more: const {'recipient': JidValue(_chat)},
        ),
      );
      final stanza = await server.receive();
      expect(stanza.attributes['recipient'], const JidValue(_chat));
      final sent = (await ourPhone.open(stanza.child('enc')!))
          .deviceSentMessage;
      expect(sent.destinationJID, '$_chat');
      expect(sent.message.conversation, 'hello');
      await expectAck(server, id);
    });

    test('in a group it goes directly, with the sender key as it is '
        'now', () async {
      final server = await loggedIn();
      final sending = client().sendGroupText(group, 'hello all');
      final members = await expectIq(server, 'w:g2', 'get');
      await server.send(
        _result(members, [
          Node(
            'group',
            attributes: const {'addressing_mode': TextValue('lid')},
            content: ChildrenContent([
              for (final user in [_chat, _ownLid])
                Node('participant', attributes: {'jid': JidValue(user)}),
            ]),
          ),
        ]),
      );
      await answerLookup(server);
      await answerBundles(server, [theirPhone, theirLaptop, ourPhone]);
      final first = await server.receive();
      final id = _text(first, 'id')!;
      await server.send(_ack(id));
      await sending;

      await server.send(
        await retry(
          id,
          from: group,
          more: {'participant': JidValue(theirLaptop.jid)},
        ),
      );
      final stanza = await server.receive();
      expect(stanza.attributes, {
        'to': const JidValue(group),
        'type': const TextValue('text'),
        'id': TextValue(id),
        't': const TextValue('1795442800'),
        'participant': JidValue(theirLaptop.jid),
      });
      final message = await theirLaptop.open(stanza.child('enc')!);
      expect(message.conversation, 'hello all');
      final given = message.senderKeyDistributionMessage;
      expect(given.groupID, '$group');
      final key = SenderKeyDistribution.parse(
        given.axolotlSenderKeyDistributionMessage,
      )!;
      expect(key.iteration, 1, reason: 'it opens what comes after');
      await expectAck(server, id);
    });

    test('a second try without keys fetches a bundle, but not twice in '
        'an hour', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      final again = await retry(id, from: theirLaptop.jid, count: 2);
      await server.send(again);
      await answerBundles(server, [theirLaptop]);
      final stanza = await server.receive();
      expect(
        (await theirLaptop.open(stanza.child('enc')!)).conversation,
        'hello',
      );
      await expectAck(server, id);
      expect(await next(), resent(theirLaptop, newSession: true, tries: 2));

      await server.send(again);
      expect((await server.receive()).tag, 'message', reason: 'no fetch');
      await expectAck(server, id);
      expect(await next(), resent(theirLaptop, newSession: false, tries: 2));
    });

    test(
      'a device with no session here has a bundle fetched at once',
      () async {
        final server = await loggedIn();
        final id = _text(await sendHello(server), 'id')!;
        sessions.held.remove(SignalAddress.of(theirLaptop.jid));
        await server.send(await retry(id, from: theirLaptop.jid));
        await answerBundles(server, [theirLaptop]);
        final stanza = await server.receive();
        expect(
          (await theirLaptop.open(stanza.child('enc')!)).conversation,
          'hello',
        );
        await expectAck(server, id);
      },
    );

    test('someone it was not sent to does not get it', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      final stranger = await _Device.make('999999999999999', 0);
      await server.send(await retry(id, from: stranger.jid, keysOf: stranger));
      await expectAck(server, id);
      expect(await next(), notResent('not among'));
      expect(sessions.held[SignalAddress.of(stranger.jid)], isNull);
    });

    test('a message not sent lately is reported, and acked so it is not '
        'asked for at every login', () async {
      final server = await loggedIn();
      await server.send(await retry('3EB0AA', from: theirPhone.jid));
      await expectAck(server, '3EB0AA');
      expect(await next(), notResent('not among'));
    });

    test('a device is answered nine times, then no more', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      final again = await retry(id, from: theirLaptop.jid);
      for (var i = 1; i < resendLimit; i++) {
        await server.send(again);
        expect((await server.receive()).tag, 'message', reason: 'time $i');
        await expectAck(server, id);
        expect(await next(), isA<MessageResent>());
      }
      await server.send(again);
      await expectAck(server, id);
      expect(await next(), notResent('too many times'));
      // Another device is still answered.
      await server.send(await retry(id, from: theirPhone.jid));
      expect((await server.receive()).tag, 'message');
    });

    test('keys that do not check out start no session', () async {
      final server = await loggedIn();
      final id = _text(await sendHello(server), 'id')!;
      log.clear();
      final other = await _Device.make(_chat.user, 9);
      final good = await retry(id, from: theirLaptop.jid, keysOf: theirLaptop);
      final forged = Node(
        good.tag,
        attributes: good.attributes,
        content: ChildrenContent([
          for (final child in good.children)
            if (child.tag == 'keys')
              _children('keys', [
                _bytes('identity', other.identity.publicKey),
                child.child('skey')!,
              ])
            else
              child,
        ]),
      );
      await server.send(forged);
      await expectAck(server, id);
      expect(await next(), notResent('badSignature'));
      expect(log, isEmpty);
    });

    test('a receipt that names no message is reported and acked', () async {
      final server = await loggedIn();
      await server.send(
        Node(
          'receipt',
          attributes: {
            'from': JidValue(theirPhone.jid),
            'id': const TextValue('r1'),
            'type': const TextValue('retry'),
          },
        ),
      );
      await expectAck(server, 'r1');
      expect(await next(), notResent('malformed'));
    });

    test('only the latest messages are held', () {
      final recent = RecentlySent();
      MessageId id(int i) => MessageId.parse('m$i')!;
      for (var i = 0; i <= RecentlySent.limit; i++) {
        recent.add(id(i), SentCopy(_chat, Uint8List(0)));
      }
      expect(recent[id(0)], isNull);
      expect(recent[id(1)], isNotNull);
      expect(recent[id(RecentlySent.limit)], isNotNull);
    });
  });

  group('asking the phone', () {
    /// A Signal session with our phone, started from its bundle as a send
    /// would have, so the next part to it is a pre-key message.
    Future<void> holdSessionWithOurPhone() async {
      final bundle = await PreKeyBundle.verify(
        registrationId: 12345,
        identityKey: ourPhone.identity.publicKey,
        signedPreKeyId: _Device.signedPreKeyId,
        signedPreKey: ourPhone.signedPreKey.publicKey,
        signature: await ourPhone.identity.sign(
          publicKeyToWire(ourPhone.signedPreKey.publicKey),
        ),
        oneTimePreKey: (
          id: PreKeyId.parse(_Device.oneTimeId)!,
          key: ourPhone.oneTime.publicKey,
        ),
      );
      final encrypter = SignalEncrypter(
        identity: credentials.keys.identity,
        registrationId: credentials.keys.registrationId,
      );
      sessions.held[SignalAddress.of(ourPhone.jid)!] = await encrypter
          .startSession(null, bundle!);
    }

    /// A part [theirPhone] sent that will not decrypt.
    Future<Decrypted> badMac(SessionRecord? _, EncryptedPart _) async =>
        throw const SignalDecryptException(DecryptFailure.badMac);

    Node incoming(String id, {int copy = 0, Node? only}) => Node(
      'message',
      attributes: {
        'from': JidValue(theirPhone.jid),
        'type': const TextValue('text'),
        'id': TextValue(id),
        't': const TextValue('1795442775'),
      },
      content: ChildrenContent([
        only ??
            Node(
              'enc',
              attributes: {
                'v': const TextValue('2'),
                'type': const TextValue('msg'),
              },
              content: BytesContent(Uint8List.fromList([0, copy])),
            ),
      ]),
    );

    Node unavailable(String id, String type) => incoming(
      id,
      only: Node('unavailable', attributes: {'type': TextValue(type)}),
    );

    /// The resend request our phone reads out of [stanza].
    Future<e2e.PeerDataOperationRequestMessage> requestIn(Node stanza) async {
      expect(stanza.tag, 'message');
      expect(_text(stanza, 'category'), 'peer');
      expect(_text(stanza, 'type'), 'text');
      expect(
        stanza.attributes['to'],
        const JidValue(UserAtServerJid('61400000000', JidServer.user)),
      );
      expect(stanza.children.first.tag, 'meta');
      expect(_text(stanza.children.first, 'appdata'), 'default');
      final message = await ourPhone.open(stanza.child('enc')!);
      final protocol = message.protocolMessage;
      expect(
        protocol.type,
        e2e.ProtocolMessage_Type.PEER_DATA_OPERATION_REQUEST_MESSAGE,
      );
      final request = protocol.peerDataOperationRequestMessage;
      expect(
        request.peerDataOperationRequestType,
        e2e.PeerDataOperationRequestType.PLACEHOLDER_MESSAGE_RESEND,
      );
      return request;
    }

    test('a message that will not decrypt asks our phone first, then gets '
        'its retry receipt; a second copy does not ask again', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(decrypt: badMac, askPhoneToResend: true);
      await server.send(incoming('in1'));

      final peer = await server.receive();
      expect(log, [
        'session ${SignalAddress.of(ourPhone.jid)}',
      ], reason: 'the stepped session is saved before the stanza goes out');
      expect(_text(peer.child('enc')!, 'type'), 'pkmsg');
      expect(peer.child('device-identity'), isNotNull);
      final [resend] = (await requestIn(peer)).placeholderMessageResendRequest;
      expect(resend.messageKey.remoteJID, '${theirPhone.jid.user}@lid');
      expect(resend.messageKey.fromMe, isFalse);
      expect(resend.messageKey.iD, 'in1');
      expect(resend.messageKey.hasParticipant(), isFalse);
      final request = _text(peer, 'id')!;
      expect(request, matches(RegExp(r'^3EB0[0-9A-F]{18}$')));
      expect(
        await next(),
        isA<PhoneAskedToResend>()
            .having((e) => e.id.value, 'id', 'in1')
            .having((e) => e.request.value, 'request', request),
      );

      final receipt = await server.receive();
      expect(receipt.tag, 'receipt');
      expect(_text(receipt, 'type'), 'retry');
      expect((await server.receive()).tag, 'ack');
      expect(await next(), isA<RetryReceiptSent>());

      await server.send(_ack(request));
      await server.send(incoming('in1', copy: 1));
      final second = await server.receive();
      expect(second.tag, 'receipt', reason: 'only the first try asks');
      expect(
        await next(),
        isA<RetryReceiptSent>().having((e) => e.tries, 'tries', 2),
      );
    });

    test('off by default: only the retry receipt goes', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(decrypt: badMac);
      await server.send(incoming('in1'));
      expect((await server.receive()).tag, 'receipt');
      expect(await next(), isA<RetryReceiptSent>());
      expect(log, isEmpty);
    });

    test('with no session with our phone, the trouble is reported and the '
        'retry receipt still goes', () async {
      final server = await loggedIn(decrypt: badMac, askPhoneToResend: true);
      await server.send(incoming('in1'));
      expect(
        await next(),
        isA<ClientTrouble>()
            .having((e) => e.doing, 'doing', 'asking the phone for in1')
            .having(
              (e) => e.error,
              'error',
              isA<MessageNotSent>().having(
                (e) => e.failure,
                'failure',
                SendFailure.noDevices,
              ),
            ),
      );
      expect((await server.receive()).tag, 'receipt');
      expect(await next(), isA<RetryReceiptSent>());
    });

    test('a refusing ack for the request is reported', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(decrypt: badMac, askPhoneToResend: true);
      await server.send(incoming('in1'));
      final request = _text(await server.receive(), 'id')!;
      expect(await next(), isA<PhoneAskedToResend>());
      await server.receive();
      await server.receive();
      expect(await next(), isA<RetryReceiptSent>());
      await server.send(_ack(request, error: '479'));
      expect(
        await next(),
        isA<ClientTrouble>().having(
          (e) => e.error,
          'error',
          isA<MessageNotSent>().having(
            (e) => e.failure,
            'failure',
            SendFailure.refused,
          ),
        ),
      );
    });

    test('a client that ends before the request is acked ends cleanly, '
        'with no trouble reported', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(decrypt: badMac, askPhoneToResend: true);
      await server.send(incoming('in1'));
      await server.receive();
      expect(await next(), isA<PhoneAskedToResend>());
      await server.receive();
      await server.receive();
      expect(await next(), isA<RetryReceiptSent>());
      await server.socket.close();
      expect(await next(), isA<ClientEnded>());
      expect(await events.moveNext(), isFalse);
    });

    test('a stanza with no copy for this device asks our phone, then is '
        'acked; a view-once or dropped copy is only acked', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(askPhoneToResend: true);
      for (final type in ['view_once', 'sender_drop']) {
        await server.send(unavailable('u-$type', type));
        expect(await next(), isA<MessageUnavailable>());
        final ack = await server.receive();
        expect(ack.tag, 'ack');
        expect(_text(ack, 'id'), 'u-$type');
      }
      await server.send(unavailable('u1', 'bot_unavailable_fanout'));
      expect(
        await next(),
        isA<MessageUnavailable>().having(
          (e) => e.kind,
          'kind',
          UnavailableKind.other,
        ),
      );
      final [resend] = (await requestIn(await server.receive()))
          .placeholderMessageResendRequest;
      expect(resend.messageKey.iD, 'u1');
      expect(await next(), isA<PhoneAskedToResend>());
      final ack = await server.receive();
      expect(ack.tag, 'ack');
      expect(_text(ack, 'id'), 'u1');
    });

    /// Opens a part of [peerFrom] to [answer]; one of [incoming] will not
    /// decrypt.
    PartDecrypter opening(e2e.Message Function() answer) => (_, part) async {
      if (part.ciphertext.first == 0) {
        throw const SignalDecryptException(DecryptFailure.badMac);
      }
      return (
        plaintext: padPlaintext(answer().writeToBuffer(), Random(1)),
        session: sessions.held[SignalAddress.of(ourPhone.jid)]!,
        usedPreKey: null,
      );
    };

    /// The phone's answer to [request]: [stored], one result each.
    e2e.Message answerTo(
      String request,
      List<WebMessageInfo> stored,
    ) => e2e.Message(
      protocolMessage: e2e.ProtocolMessage(
        type: e2e
            .ProtocolMessage_Type
            .PEER_DATA_OPERATION_REQUEST_RESPONSE_MESSAGE,
        peerDataOperationRequestResponseMessage:
            e2e.PeerDataOperationRequestResponseMessage(
              peerDataOperationRequestType:
                  e2e.PeerDataOperationRequestType.PLACEHOLDER_MESSAGE_RESEND,
              stanzaID: request,
              peerDataOperationResult: [
                for (final message in stored)
                  e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult(
                    placeholderMessageResendResponse:
                        e2e.PeerDataOperationRequestResponseMessage_PeerDataOperationResult_PlaceholderMessageResendResponse(
                          webMessageInfoBytes: message.writeToBuffer(),
                        ),
                  ),
              ],
            ),
      ),
    );

    WebMessageInfo storedCopy(String id) => WebMessageInfo(
      key: MessageKey(remoteJID: '${_chat.user}@lid', fromMe: false, iD: id),
      message: e2e.Message(conversation: 'hello again'),
    );

    /// A peer message from [from] that [opening] opens.
    Node peerFrom(Jid from, String id) => Node(
      'message',
      attributes: {
        'from': JidValue(from),
        'type': const TextValue('text'),
        'category': const TextValue('peer'),
        'id': TextValue(id),
      },
      content: ChildrenContent([
        Node(
          'enc',
          attributes: {
            'v': const TextValue('2'),
            'type': const TextValue('msg'),
          },
          content: BytesContent(Uint8List.fromList([1])),
        ),
      ]),
    );

    test("the phone's answer is handed over as the message asked for, before "
        'the answer itself is receipted', () async {
      await holdSessionWithOurPhone();
      late String request;
      final server = await loggedIn(
        decrypt: opening(() => answerTo(request, [storedCopy('in1')])),
        askPhoneToResend: true,
      );
      await server.send(incoming('in1'));
      request = _text(await server.receive(), 'id')!;
      expect(await next(), isA<PhoneAskedToResend>());
      expect((await server.receive()).tag, 'receipt');
      expect((await server.receive()).tag, 'ack');
      expect(await next(), isA<RetryReceiptSent>());
      await server.send(_ack(request));

      await server.send(peerFrom(ourPhone.jid.addressed, 'peer1'));
      final peerReceipt = await server.receive();
      expect(_text(peerReceipt, 'type'), 'peer_msg');
      expect(_text(peerReceipt, 'id'), 'peer1');
      expect((await server.receive()).tag, 'receipt');
      expect(await next(), isA<MessageReceipted>());

      final [message, carrier] = delivered;
      expect(message.id.value, 'in1');
      expect(message.phoneRequest?.value, request);
      expect(message.chat, _chat);
      expect(message.sender, _chat);
      expect(
        message.content,
        isA<E2EContent>().having(
          (c) => c.message.conversation,
          'conversation',
          'hello again',
        ),
      );
      expect(carrier.id.value, 'peer1');
      expect(carrier.phoneRequest, isNull);
    });

    test('an answer from anyone but our phone hands nothing over', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(
        decrypt: opening(() => answerTo('3EB0AA', [storedCopy('forged')])),
      );
      final ourLaptop = DeviceJid(_ownLid.user, JidDomain.lid, 9);
      for (final from in [theirPhone.jid.addressed, ourLaptop]) {
        await server.send(peerFrom(from, 'peer1'));
        expect(await next(), isA<MessageReceipted>());
      }
      expect(delivered.map((m) => m.id.value), ['peer1', 'peer1']);
    });

    test('a result that cannot be read is reported, and the rest are still '
        'handed over', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(
        decrypt: opening(
          () => answerTo('3EB0AA', [
            storedCopy('in1')..clearMessage(),
            storedCopy('in2'),
          ]),
        ),
      );
      await server.send(peerFrom(ourPhone.jid.addressed, 'peer1'));
      expect(
        await next(),
        isA<ClientTrouble>().having(
          (e) => e.doing,
          'doing',
          "reading the phone's answer peer1",
        ),
      );
      expect(await next(), isA<MessageReceipted>());
      expect(delivered.map((m) => m.id.value), ['in2', 'peer1']);
    });

    test('when deliver throws for it, the answer is left on the server and '
        'read again when it comes back', () async {
      await holdSessionWithOurPhone();
      final server = await loggedIn(
        decrypt: opening(() => answerTo('3EB0AA', [storedCopy('in1')])),
      );
      deliverFails = const FormatException('disk full');
      await server.send(peerFrom(ourPhone.jid.addressed, 'peer1'));
      expect(
        await next(),
        isA<DeliverFailed>().having((e) => e.id.value, 'id', 'peer1'),
      );
      expect(log, isEmpty, reason: 'neither delivered nor kept');
      await server.send(peerFrom(ourPhone.jid.addressed, 'peer1'));
      expect(await next(), isA<MessageReceipted>());
      expect(delivered.map((m) => m.id.value), ['in1', 'peer1']);
    });
  });
}
