import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:protobuf/protobuf.dart' show InvalidProtocolBufferException;

import '../binary/jid.dart';
import '../proto/waAdv/WAAdv.pb.dart';

/// What a device learns about the account when the phone links it.
final class LinkedAccount {
  LinkedAccount._({
    required this.phoneNumberJid,
    required this.lid,
    required this.signedDeviceIdentity,
    required this.platform,
    required this.businessName,
  });

  /// [phoneNumberJid] must be on the WhatsApp server and [lid] on the LID
  /// server; [signedDeviceIdentity] carries all three signatures and the
  /// account's signature key.
  factory LinkedAccount({
    required DeviceJid phoneNumberJid,
    required DeviceJid lid,
    required ADVSignedDeviceIdentity signedDeviceIdentity,
    required String platform,
    String? businessName,
  }) {
    if (phoneNumberJid.domain != JidDomain.whatsapp) {
      throw ArgumentError.value(phoneNumberJid, 'phoneNumberJid');
    }
    if (lid.domain != JidDomain.lid) {
      throw ArgumentError.value(lid, 'lid');
    }
    if (signedDeviceIdentity.accountSignatureKey.length != 32 ||
        signedDeviceIdentity.deviceSignature.length != 64) {
      throw ArgumentError.value(
        signedDeviceIdentity,
        'signedDeviceIdentity',
        'needs the account key and the device signature',
      );
    }
    return LinkedAccount._(
      phoneNumberJid: phoneNumberJid,
      lid: lid,
      signedDeviceIdentity: signedDeviceIdentity,
      platform: platform,
      businessName: businessName,
    );
  }

  /// This device's address under the account's phone number.
  final DeviceJid phoneNumberJid;

  /// This device's address under the account's LID.
  final DeviceJid lid;

  /// The account's signed statement that this device belongs to it, with
  /// this device's own signature added.
  final ADVSignedDeviceIdentity signedDeviceIdentity;

  /// The phone's platform as the server names it, such as `android` or `smbi`.
  final String platform;

  /// The business name, for a WhatsApp Business account.
  final String? businessName;

  /// The account's main identity key: device 0's Signal identity.
  Uint8List get accountIdentityKey =>
      Uint8List.fromList(signedDeviceIdentity.accountSignatureKey);

  static LinkedAccount fromJson(JsonObject json) {
    final Uint8List identityBytes;
    try {
      identityBytes = base64.decode(json.string('signedDeviceIdentity'));
    } on FormatException {
      throw JsonFieldException('signedDeviceIdentity', 'base64');
    }
    final ADVSignedDeviceIdentity identity;
    try {
      identity = ADVSignedDeviceIdentity.fromBuffer(identityBytes);
    } on InvalidProtocolBufferException {
      throw JsonFieldException('signedDeviceIdentity', 'a signed identity');
    }
    if (identity.accountSignatureKey.length != 32 ||
        identity.deviceSignature.length != 64) {
      throw JsonFieldException('signedDeviceIdentity', 'fully signed');
    }
    final phoneNumberJid = _deviceJid(json.object('phoneNumberJid'));
    if (phoneNumberJid.domain != JidDomain.whatsapp) {
      throw JsonFieldException('phoneNumberJid', 'a WhatsApp device JID');
    }
    final lid = _deviceJid(json.object('lid'));
    if (lid.domain != JidDomain.lid) {
      throw JsonFieldException('lid', 'a LID device JID');
    }
    return LinkedAccount._(
      phoneNumberJid: phoneNumberJid,
      lid: lid,
      signedDeviceIdentity: identity,
      platform: json.string('platform'),
      businessName: json.stringOrNull('businessName'),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'phoneNumberJid': _deviceJidJson(phoneNumberJid),
    'lid': _deviceJidJson(lid),
    'signedDeviceIdentity': base64.encode(signedDeviceIdentity.writeToBuffer()),
    'platform': platform,
    'businessName': ?businessName,
  });
}

DeviceJid _deviceJid(JsonObject json) => DeviceJid.fromWire(
  json.string('user'),
  json.integer('domain'),
  json.integer('device'),
);

JsonObject _deviceJidJson(DeviceJid jid) => JsonObject.of({
  'user': jid.user,
  'domain': jid.domainOrAgentByte,
  'device': jid.device,
});
