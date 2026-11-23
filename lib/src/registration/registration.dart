import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show md5;
import 'package:cryptography/cryptography.dart';

import '../crypto/xeddsa.dart';
import '../proto/waCompanionReg/WACompanionReg.pb.dart';
import '../proto/waWa6/WAWebProtobufsWa6.pb.dart';

/// The WhatsApp Web version this client presents, as whatsmeow 19d6135 does.
const List<int> whatsAppWebVersion = [2, 3000, 1054751086];

/// The name the phone shows for this device under Linked devices.
const String linkedDeviceName = 'intersyntactic';

/// libsignal's type byte for a Curve25519 public key.
const int _djbType = 0x05;

/// The keys a device holds before it is linked: everything the
/// registration payload and the pairing QR code carry.
final class UnpairedDeviceKeys {
  UnpairedDeviceKeys._({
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

  static Future<UnpairedDeviceKeys> generate({Random? random}) async {
    final source = random ?? Random.secure();
    final x25519 = X25519();
    final identity = await IdentityKeyPair.generate();
    final signedPreKey = await x25519.newKeyPair();
    final signedPublic = (await signedPreKey.extractPublicKey()).bytes;
    return UnpairedDeviceKeys._(
      noiseKey: await x25519.newKeyPair(),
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

  /// The ClientPayload an unlinked device sends at the end of the
  /// handshake, asking the server to start pairing. Ported from whatsmeow's
  /// getRegistrationPayload over its BaseClientPayload and DeviceProps.
  Future<ClientPayload> registrationPayload() async {
    final versionText = whatsAppWebVersion.join('.');
    final deviceProps = DeviceProps()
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

    final registrationId = ByteData(4)..setUint32(0, this.registrationId);
    final preKeyId = ByteData(4)..setUint32(0, signedPreKeyId);
    return ClientPayload()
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
      ..connectReason = ClientPayload_ConnectReason.USER_ACTIVATED
      ..devicePairingData = (ClientPayload_DevicePairingRegistrationData()
        ..eRegid = registrationId.buffer.asUint8List()
        ..eKeytype = [_djbType]
        ..eIdent = identity.publicKey
        ..eSkeyID = preKeyId.buffer.asUint8List(1)
        ..eSkeyVal = (await signedPreKey.extractPublicKey()).bytes
        ..eSkeySig = signedPreKeySignature
        ..buildHash = md5.convert(utf8.encode(versionText)).bytes
        ..deviceProps = deviceProps.writeToBuffer())
      ..passive = false
      ..pull = false;
  }
}
