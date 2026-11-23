// XEdDSA checked against libsignal (go.mau.fi/libsignal v0.2.3, as
// whatsmeow 19d6135 uses it): signatures libsignal made must verify here,
// and signatures made here were accepted by libsignal's VerifySignature.
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/src/crypto/xeddsa.dart';
import 'package:test/test.dart';

Uint8List _hex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

String _toHex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// (public key, message, signature), each made by libsignal's
/// CalculateSignature with a random key and nonce.
const _libsignalSignatures = [
  (
    'f67135a773bf170265bea16e8de73eb584c10b39f29cc46bdbb7be80535e397a',
    'b512fd88b3d21477184b9ca174552599c9635d23e4a54c8f9b227f8b1c4926852c',
    '6dd979299726f5215c12d8dddbaa7aca0689386c3077f04af720abfe63498379987e9895d334a8cbc9bed61972510a7e6fc42c09bc2c1beebdc8835ae1318f0a',
  ),
  (
    '51fc7ee809cec4d84733e053b37f4f019b274cd510044a9cfec84e06a7497d30',
    '4156bf97bd9cedd20f4365f56b68f8c9b3fb9950168b275532f4aff6a5f9038748af',
    '3f4f7f661681bcd7b75570e6636f510ccb39d48de46bb601974d8dd89aed3c9d5deea716a713ac35d4099a47e6dfe93f0aa19aeed96a8684bbd855c3f3a1a10a',
  ),
  (
    'd11a209ed6719349ef8eb092fd6188076558d062d639c8d638a3ffe6e82d1310',
    'c205f2948a60014ef7a06cce54f875026742a9137041c565a73ec658c00ba90580a46e',
    '36873e70a27ed4f5f5dda311049bd1e2bbe111c3410b7af40527b20278095b6adfea70b75757f8eda3eb8774d9af55f443c0c65df38ba019f9a9a3cce2a4e908',
  ),
  (
    '8d96e6f7b59920f03b00fab3ab8164a75d8447aeea861d92f00f27e32b15ca1e',
    '3766bca67e1a14a44e4a12a6733e7d9c88be38e29898389d00d88a9df10c0980ed4a224c',
    '03bafbea9df0ed19a077578b7af8a87b84f0914a505d10a14208ef76bf8f8a1beea0347f189df88205633304b0d25e61cee0eebe3ec1058658d7d4a5e338a40b',
  ),
  (
    '0fa8a1e42c3571815f991551a0005184ef91401c2200ceb6711d1e49b5a26d5f',
    'd107ec49618b6fff54575d0c1e985a1214d3dca39eddbe54e9a20040e274aaa561f7297ed8',
    'aa8a901f4201138be624d68e958c7c268945f7c4bf29195938289df0ddb296c0af8c4b23650a652ec678fb84e907ec6f0ec5d83e4e3e0ce5b44bbf9af934f28c',
  ),
  (
    'efe9bfe2ead8b19458486bf3f7fd57fcd4d0fa4ccbc93704af9def8fdbda934c',
    '25967ded4ec99636ac00349fc5e161c2d099c74e96e40b5e8ee1d1189c39fde05aade3ec47ba',
    '25c35cb645bc7905ab2d96988624044fc4ebe841f94462c6f108516aea7113781fb250a7884b77cf64b40c7c89eba28f43bec488fc11562712bcc2ce0c08ed02',
  ),
  (
    '36a04a350c1a4e83033309a5b560cd23a1391220f19e4d9d1d7722eb9552c358',
    '96d917d36d3b0656b3cde9dad5ba76140567db3eb2fb0dba792f0b609d8f513b047cedbe602b59',
    '7e51da8f73627a9a4528467f10bf794bb569d8090caefeeaad55aeeefa20301cc5b48df59d9de6294d16fa6a9f1440c19f00fe03f0e596d7216987f494515f08',
  ),
  (
    '9fdd2801a323a962da8cf813ff862f52eec0f94bb2efbd4e81d9d9ce82eeea68',
    '4bc720003ef91bef4332200764bdec24851b5d2b29f47612db8753a93d1e9414be765a3ade7deb6a',
    'c76b0c782dcb89ad50ae20cec5d8c81bb9e26e09a2ff40d9fd6fcd77f72bf1e880793acb58f23384337af39e447661b25bdcafd0aef63c427da90883fa6f2e0e',
  ),
];

/// (public key, message, signature) made here from seeds
/// `(j * 7 + i * 31) & 0xff`; libsignal's VerifySignature accepted each one
/// and rejected each with bit 0 of byte 10 flipped.
const _acceptedByLibsignal = [
  (
    '54f0ff864e8a813779dce5a00f46fc067b8005ead9b05e4fe48ef9605eb21b71',
    '000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f2021222324252627',
    '30344aee8ffd264e459109b4546084dbcd6a5ee58aa90f627a6a56f22b60da2ff6fd5c184667bfa59ddbd5bbb4e6690ac9c75478a855141c2a9f4126a49b2905',
  ),
  (
    'a7a620f2b1e36bf5ceb3466b46a9a555c66a6689c22e8d2a8a344288ee58c52c',
    '010003020504070609080b0a0d0c0f0e111013121514171619181b1a1d1c1f1e212023222524272629',
    'ee06b3562b98fde3b3982b43fd6b84272c2f1b1ac6e8d744882176c9eec0ddf783e757892431424f8651e7dc106dd874b6302edfb15f667461627e777a12dd80',
  ),
  (
    'c915d159a86e94a36e7baf2f71084f404948cea4a101b5569d77d03b980fe34f',
    '02030001060704050a0b08090e0f0c0d12131011161714151a1b18191e1f1c1d22232021262724252a2b',
    'eb7d09b8c8b7c14e3fbd2054ab03f2dd4a57ad62e6e835028f977d245d45e7e5500a35cffa6c10e1202ae2ddeb5a690d5ada3598e5ca965a147906c285d9c984',
  ),
  (
    '06498e0d51d3ea2b69e991ce4f801b3cce12c6a48cd707ff128ca179b4308b3b',
    '03020100070605040b0a09080f0e0d0c13121110171615141b1a19181f1e1d1c23222120272625242b2a29',
    '554cd06565ffa604c1a324ae52b252c9ce0297796dd3bbac83d4ed23c1ec7f454248f58cd06d0cd0e3bacd309f795e222f9eb6561b7cd8eca2f388d23e51f284',
  ),
  (
    '0ba01b3a90d062489042fbb819dce70aae068ca8280358568b4707821b30d37c',
    '04050607000102030c0d0e0f08090a0b14151617101112131c1d1e1f18191a1b24252627202122232c2d2e2f',
    '5ecad12257910338a35a97746edbb2a0e8c9d2676bf4bdecb40eb49b257959befcd3132c49a6b00800cf90589b2f861af18bce3f1702e182a74d905781711104',
  ),
  (
    'e13e105789a8303811a795ac22de455357ac6418c71690fdc6fe485e199f6827',
    '05040706010003020d0c0f0e09080b0a15141716111013121d1c1f1e19181b1a25242726212023222d2c2f2e29',
    '32c9d9af8b694b476305e3012a99970642608eb6659b30d653d4351a3f2238cd5ef1c3e7d6dbca5d97b67edd7230dc7d2c613ca52bf50643adcc24de74527489',
  ),
  (
    '1db81de4a97ab8c7e402d0fdd6ea62c58ff46894d4c325c441ccd3528ebb2d7d',
    '06070405020300010e0f0c0d0a0b080916171415121310111e1f1c1d1a1b181926272425222320212e2f2c2d2a2b',
    'f38243d5b35ab088c86e4f40a58c7d956fcb973e6c4a87c7070b306e0787d8b3784860353ee2412ffd4204bf9e2727fa65f5d25fa40f54f579416c96e99ea58e',
  ),
  (
    'f3b19f9c5d9ba2db7889e4b2776a446392d32aceb62a8e34810f520a4dc5022c',
    '07060504030201000f0e0d0c0b0a090817161514131211101f1e1d1c1b1a191827262524232221202f2e2d2c2b2a29',
    'c68cb8668f790655c9d17a2f2e7e6bc2016430ac9405beccf72d87b42ff01dc48c1f08e30290e9be515f78eac6ed953edcf2121696104e5d7c580e5ccda99a83',
  ),
];

void main() {
  group('xeddsaVerify', () {
    for (final (i, (key, message, signature)) in _libsignalSignatures.indexed) {
      test('accepts libsignal signature $i', () async {
        expect(
          await xeddsaVerify(_hex(key), _hex(message), _hex(signature)),
          isTrue,
        );
      });
      test('rejects libsignal signature $i with a byte changed', () async {
        for (final at in [0, 31, 32, 62, 63]) {
          final bad = _hex(signature)..[at] ^= 0x01;
          expect(
            await xeddsaVerify(_hex(key), _hex(message), bad),
            isFalse,
            reason: 'byte $at',
          );
        }
        final otherMessage = _hex(message)..[0] ^= 0x01;
        expect(
          await xeddsaVerify(_hex(key), otherMessage, _hex(signature)),
          isFalse,
        );
      });
    }

    test('rejects a public key that is not a field element', () async {
      final (_, message, signature) = _libsignalSignatures.first;
      final notCanonical = Uint8List(32)..fillRange(0, 32, 0xff);
      notCanonical[31] = 0x7f;
      expect(
        await xeddsaVerify(notCanonical, _hex(message), _hex(signature)),
        isFalse,
      );
    });
  });

  group('IdentityKeyPair', () {
    for (final (i, (key, message, signature)) in _acceptedByLibsignal.indexed) {
      test('seed $i reproduces what libsignal accepted', () async {
        final pair = await IdentityKeyPair.fromSeed(
          List.generate(32, (j) => (j * 7 + i * 31) & 0xff),
        );
        expect(_toHex(pair.publicKey), key);
        // Ed25519 signing is deterministic, so the bytes match exactly.
        expect(_toHex(await pair.sign(_hex(message))), signature);
      });
    }

    test('the signing key and the agreeing key are the same key', () async {
      final ours = await IdentityKeyPair.generate();
      final theirs = await IdentityKeyPair.generate();
      expect(
        await ours.agree(theirs.publicKey),
        await theirs.agree(ours.publicKey),
      );
      final message = [1, 2, 3];
      expect(
        await xeddsaVerify(ours.publicKey, message, await ours.sign(message)),
        isTrue,
      );
    });
  });
}
