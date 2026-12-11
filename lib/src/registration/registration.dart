import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:crypto/crypto.dart' show md5;
import 'package:cryptography/cryptography.dart';
import 'package:fixnum/fixnum.dart';

import '../crypto/xeddsa.dart';
import '../pairing/linked_account.dart';
import '../proto/waCompanionReg/WACompanionReg.pb.dart';
import '../proto/waWa6/WAWebProtobufsWa6.pb.dart';

/// The WhatsApp Web version this client presents: `waVersion` in
/// whatsmeow's store/clientpayload.go. tool/check_upstream.dart opens a PR
/// for each new one.
const List<int> whatsAppWebVersion = [2, 3000, 1054751086];

/// The name the phone shows for this device under Linked devices.
const String linkedDeviceName = 'intersyntactic';

/// libsignal's type byte for a Curve25519 public key.
const int _djbType = 0x05;

final _x25519 = X25519();

/// The keys a device makes for itself before it is linked and keeps for as
/// long as it stays linked.
final class DeviceKeys {
  DeviceKeys._({
    required this.noiseKey,
    required this.identity,
    required this.signedPreKeyId,
    required this.signedPreKey,
    required this.signedPreKeySignature,
    required this.registrationId,
    required this.advSecret,
  });

  /// The static key of the Noise handshake.
  final SimpleKeyPair noiseKey;

  /// The Signal identity key.
  final IdentityKeyPair identity;

  final int signedPreKeyId;
  final SimpleKeyPair signedPreKey;

  /// [identity]'s XEdDSA signature over 0x05 ‖ the signed prekey's public key.
  final Uint8List signedPreKeySignature;

  final int registrationId;

  /// The secret the phone uses to authenticate the pairing it sends back.
  final Uint8List advSecret;

  static Future<DeviceKeys> generate({Random? random}) async {
    final source = random ?? Random.secure();
    final identity = await IdentityKeyPair.generate();
    final signedPreKey = await _x25519.newKeyPair();
    final signedPublic = (await signedPreKey.extractPublicKey()).bytes;
    return DeviceKeys._(
      noiseKey: await _x25519.newKeyPair(),
      identity: identity,
      signedPreKeyId: 1,
      signedPreKey: signedPreKey,
      signedPreKeySignature: await identity.sign([_djbType, ...signedPublic]),
      registrationId: source.nextInt(1 << 32),
      advSecret: Uint8List.fromList(
        List.generate(32, (_) => source.nextInt(256)),
      ),
    );
  }

  /// Reads keys written by [toJson].
  static Future<DeviceKeys> fromJson(JsonObject json) async {
    Future<SimpleKeyPair> x25519(String field) =>
        _x25519.newKeyPairFromSeed(_bytes(json, field, 32));
    return DeviceKeys._(
      noiseKey: await x25519('noisePrivateKey'),
      identity: await IdentityKeyPair.fromSeed(
        _bytes(json, 'identitySeed', 32),
      ),
      signedPreKeyId: json.integer('signedPreKeyId'),
      signedPreKey: await x25519('signedPreKeyPrivateKey'),
      signedPreKeySignature: _bytes(json, 'signedPreKeySignature', 64),
      registrationId: json.integer('registrationId'),
      advSecret: _bytes(json, 'advSecret', 32),
    );
  }

  Future<JsonObject> toJson() async => JsonObject.of({
    'noisePrivateKey': base64.encode(await noiseKey.extractPrivateKeyBytes()),
    'identitySeed': base64.encode(identity.seed),
    'signedPreKeyId': signedPreKeyId,
    'signedPreKeyPrivateKey': base64.encode(
      await signedPreKey.extractPrivateKeyBytes(),
    ),
    'signedPreKeySignature': base64.encode(signedPreKeySignature),
    'registrationId': registrationId,
    'advSecret': base64.encode(advSecret),
  });

  /// The ClientPayload an unlinked device sends at the end of the
  /// handshake, asking the server to start pairing. Ported from whatsmeow's
  /// getRegistrationPayload over its BaseClientPayload and DeviceProps.
  Future<ClientPayload> registrationPayload() async {
    final versionText = whatsAppWebVersion.join('.');
    final registrationId = ByteData(4)..setUint32(0, this.registrationId);
    final preKeyId = ByteData(4)..setUint32(0, signedPreKeyId);
    return _basePayload()
      ..devicePairingData = (ClientPayload_DevicePairingRegistrationData()
        ..eRegid = registrationId.buffer.asUint8List()
        ..eKeytype = [_djbType]
        ..eIdent = identity.publicKey
        ..eSkeyID = preKeyId.buffer.asUint8List(1)
        ..eSkeyVal = (await signedPreKey.extractPublicKey()).bytes
        ..eSkeySig = signedPreKeySignature
        ..buildHash = md5.convert(utf8.encode(versionText)).bytes
        ..deviceProps = _deviceProps().writeToBuffer())
      ..passive = false
      ..pull = false;
  }
}

/// The ClientPayload a linked device logs in with. Ported from whatsmeow's
/// getLoginPayload.
ClientPayload loginPayload(LinkedAccount account) => _basePayload()
  ..username = Int64.parseInt(account.phoneNumberJid.user)
  ..device = account.phoneNumberJid.device
  ..passive = true
  ..pull = true
  ..lidDbMigrated = true
  ..lc = 1;

ClientPayload _basePayload() => ClientPayload()
  ..userAgent = (ClientPayload_UserAgent()
    ..platform = ClientPayload_UserAgent_Platform.WEB
    ..releaseChannel = ClientPayload_UserAgent_ReleaseChannel.RELEASE
    ..appVersion = (ClientPayload_UserAgent_AppVersion()
      ..primary = whatsAppWebVersion[0]
      ..secondary = whatsAppWebVersion[1]
      ..tertiary = whatsAppWebVersion[2])
    ..mcc = '000'
    ..mnc = '000'
    ..osVersion = '0.1'
    ..manufacturer = ''
    ..device = 'Desktop'
    ..osBuildNumber = '0.1'
    ..localeLanguageIso6391 = 'en'
    ..localeCountryIso31661Alpha2 = 'US')
  ..webInfo = (ClientPayload_WebInfo()
    ..webSubPlatform = ClientPayload_WebInfo_WebSubPlatform.WEB_BROWSER)
  ..connectType = ClientPayload_ConnectType.WIFI_UNKNOWN
  ..connectReason = ClientPayload_ConnectReason.USER_ACTIVATED;

DeviceProps _deviceProps() => DeviceProps()
  ..os = linkedDeviceName
  ..version = (DeviceProps_AppVersion()
    ..primary = 0
    ..secondary = 1
    ..tertiary = 0)
  ..historySyncConfig = (DeviceProps_HistorySyncConfig()
    ..storageQuotaMb = 10240
    ..inlineInitialPayloadInE2EeMsg = true
    ..supportCallLogHistory = true
    ..supportBotUserAgentChatHistory = true
    ..supportCagReactionsAndPolls = true
    ..supportBizHostedMsg = true
    ..supportRecentSyncChunkMessageCountTuning = true
    ..supportHostedGroupMsg = true
    ..supportFbidBotChatHistory = true
    ..supportMessageAssociation = true
    ..supportGroupHistory = true
    ..thumbnailSyncDaysLimit = 60
    ..supportManusHistory = true
    ..supportHatchHistory = true)
  ..platformType = DeviceProps_PlatformType.UNKNOWN
  ..requireFullSync = false;

/// A base64 field that must decode to exactly [length] bytes.
Uint8List _bytes(JsonObject json, String field, int length) {
  final Uint8List bytes;
  try {
    bytes = base64.decode(json.string(field));
  } on FormatException {
    throw JsonFieldException(field, 'base64');
  }
  if (bytes.length != length) {
    throw JsonFieldException(field, '$length bytes of base64');
  }
  return bytes;
}
