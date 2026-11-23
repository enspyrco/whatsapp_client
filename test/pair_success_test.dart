// answerPairSuccess against whatsmeow's pair-success; see the fixture.
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pair_success.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/proto/waAdv/WAAdv.pb.dart';
import 'package:test/test.dart';

import 'support/pair_success_fixture.dart';

/// The fixture with the pair-success child tagged [tag] replaced.
Node _withPairSuccessChild(String tag, Node Function(Node) replace) {
  final iq = decodeBinaryNode(pairSuccessFixture);
  final success = iq.child('pair-success')!;
  return Node(
    iq.tag,
    attributes: iq.attributes,
    content: ChildrenContent([
      Node(
        success.tag,
        content: ChildrenContent([
          for (final child in success.children)
            child.tag == tag ? replace(child) : child,
        ]),
      ),
    ]),
  );
}

List<int> _deviceIdentityBytes() =>
    switch (decodeBinaryNode(pairSuccessFixture)
        .child('pair-success')!
        .child('device-identity')!
        .content) {
      BytesContent(:final bytes) => bytes,
      _ => throw StateError('fixture has no identity bytes'),
    };

PairSuccessStanza _request([Node? node]) {
  final request = PairingRequest.parse(
    node ?? decodeBinaryNode(pairSuccessFixture),
  );
  if (request is! PairSuccessStanza) throw StateError('not a pair-success');
  return request;
}

void main() {
  test('the identity seed gives the public key whatsmeow derived', () async {
    expect((await fixtureKeys()).identity.publicKey, ourIdentityPublic);
  });

  test('whatsmeow\'s pair-success parses into its parts', () {
    final request = _request();
    expect(request, isA<PairSuccessRequest>());
    request as PairSuccessRequest; // cast-ok: checked on the line above
    expect(request.id, const IqId('pair-1'));
    expect(
      request.phoneNumberJid,
      DeviceJid('61400000000', JidDomain.whatsapp, 7),
    );
    expect(request.lid, DeviceJid('123456789012345', JidDomain.lid, 7));
    expect(request.platform, 'smbi');
    expect(request.businessName, isNull);
  });

  test('a genuine pair-success is accepted and signed back', () async {
    final answer = await answerPairSuccess(_request(), await fixtureKeys());
    expect(answer, isA<PairingAccepted>());
    answer as PairingAccepted; // cast-ok: checked on the line above

    expect(answer.account.phoneNumberJid.user, '61400000000');
    expect(answer.account.accountIdentityKey, accountPublic);

    final reply = answer.reply;
    expect(reply.tag, 'iq');
    expect(reply.attributes['type'], const TextValue('result'));
    expect(reply.attributes['id'], const TextValue('pair-1'));
    final identityNode = reply
        .child('pair-device-sign')!
        .child('device-identity')!;
    expect(identityNode.attributes['key-index'], const TextValue('3'));
    final sent = ADVSignedDeviceIdentity.fromBuffer(
      (identityNode.content! as BytesContent).bytes, // cast-ok: a typed field
    );
    expect(sent.hasAccountSignatureKey(), isFalse);
    expect(
      await xeddsaVerify(ourIdentityPublic, [
        6,
        1,
        ...sent.details,
        ...ourIdentityPublic,
        ...accountPublic,
      ], Uint8List.fromList(sent.deviceSignature)),
      isTrue,
    );
    // Ed25519 signing is deterministic, so the reply is too. These bytes
    // passed libsignal's VerifySignature (TestCheckDeviceReply in the
    // generator).
    expect(encodeBinaryNode(reply), expectedReplyFixture);
  });

  test('a pair-success for another advSecret is refused 401', () async {
    final answer = await answerPairSuccess(
      _request(),
      await fixtureKeys(advSecret: 0x71),
    );
    expect(
      answer,
      isA<PairingRefused>().having(
        (a) => a.refusal,
        'refusal',
        PairingRefusal.hmacMismatch,
      ),
    );
    expect(
      answer.reply.child('error')!.attributes['code'],
      const TextValue('401'),
    );
  });

  test('a pair-success vouching for another identity is refused', () async {
    final answer = await answerPairSuccess(
      _request(),
      await fixtureKeys(identitySeed: 0x11),
    );
    expect(
      answer,
      isA<PairingRefused>().having(
        (a) => a.refusal,
        'refusal',
        PairingRefusal.signatureMismatch,
      ),
    );
  });

  test('a pair-success with no device is answered 500', () async {
    final node = Node(
      'iq',
      attributes: {
        'from': const JidValue(serverJid),
        'id': const TextValue('pair-2'),
      },
      content: ChildrenContent([
        Node(
          'pair-success',
          content: ChildrenContent([
            Node('device-identity', content: BytesContent([1, 2, 3])),
          ]),
        ),
      ]),
    );
    final request = _request(node);
    expect(request, isA<MalformedPairSuccess>());
    final answer = await answerPairSuccess(request, await fixtureKeys());
    expect(
      answer.reply,
      pairError(const IqId('pair-2'), PairingRefusal.malformed),
    );
  });

  test('an HMAC wrong only in its last byte is refused', () async {
    final container = ADVSignedDeviceIdentityHMAC.fromBuffer(
      _deviceIdentityBytes(),
    );
    container.hMAC.last ^= 1;
    final answer = await answerPairSuccess(
      _request(
        _withPairSuccessChild(
          'device-identity',
          (node) =>
              Node(node.tag, content: BytesContent(container.writeToBuffer())),
        ),
      ),
      await fixtureKeys(),
    );
    expect(
      answer,
      isA<PairingRefused>().having(
        (a) => a.refusal,
        'refusal',
        PairingRefusal.hmacMismatch,
      ),
    );
  });

  test('a LID on the WhatsApp server is malformed', () {
    final request = _request(
      _withPairSuccessChild(
        'device',
        (node) => Node(
          node.tag,
          attributes: {
            ...node.attributes,
            'lid': JidValue(
              DeviceJid('123456789012345', JidDomain.whatsapp, 7),
            ),
          },
        ),
      ),
    );
    expect(request, isA<MalformedPairSuccess>());
  });

  test('an iq from anyone but the server is not a pairing request', () {
    final node = decodeBinaryNode(pairSuccessFixture);
    final forged = Node(
      node.tag,
      attributes: {
        ...node.attributes,
        'from': JidValue(const UserAtServerJid('61400000000', JidServer.user)),
      },
      content: node.content,
    );
    expect(PairingRequest.parse(forged), isNull);
  });
}
