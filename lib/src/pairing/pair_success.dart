// Checking the phone's pair-success and signing this device into the
// account. Ported from whatsmeow 19d6135 pair.go handlePair.
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show Hmac, sha256;
import 'package:protobuf/protobuf.dart' show InvalidProtocolBufferException;

import '../binary/node.dart';
import '../crypto/xeddsa.dart';
import '../proto/waAdv/WAAdv.pb.dart';
import '../registration/registration.dart';
import 'linked_account.dart';
import 'pairing_stanzas.dart';

const _accountSignaturePrefix = [6, 0];
const _deviceSignaturePrefix = [6, 1];
const _hostedAccountSignaturePrefix = [6, 5];

/// What this device makes of a pair-success.
sealed class PairSuccessAnswer {
  const PairSuccessAnswer(this.reply);

  /// The node to send back to the server.
  final Node reply;
}

/// The phone's statement checked out; [reply] signs this device in.
final class PairingAccepted extends PairSuccessAnswer {
  const PairingAccepted(super.reply, this.account);

  final LinkedAccount account;
}

/// The statement did not check out; [reply] tells the server why.
final class PairingRefused extends PairSuccessAnswer {
  const PairingRefused(super.reply, this.refusal);

  final PairingRefusal refusal;
}

/// Checks [request] against [keys] and makes the reply.
///
/// The phone proves the pairing twice: an HMAC under the advSecret from the
/// QR code shows it read this device's code, and the account key's
/// signature over the details and this device's identity key shows the
/// account vouches for this device. This device then adds its own
/// signature over the same details and the account key.
Future<PairSuccessAnswer> answerPairSuccess(
  PairSuccessStanza request,
  DeviceKeys keys,
) async {
  PairingRefused refuse(PairingRefusal refusal) =>
      PairingRefused(pairError(request.id, refusal), refusal);

  final PairSuccessRequest success;
  switch (request) {
    case final PairSuccessRequest s:
      success = s;
    case MalformedPairSuccess():
      return refuse(PairingRefusal.malformed);
  }

  final ADVSignedDeviceIdentityHMAC container;
  final ADVSignedDeviceIdentity signed;
  final ADVDeviceIdentity details;
  try {
    container = ADVSignedDeviceIdentityHMAC.fromBuffer(success.deviceIdentity);
    final hostedPrefix = container.accountType == ADVEncryptionType.HOSTED
        ? _hostedAccountSignaturePrefix
        : const <int>[];
    final expected = Hmac(
      sha256,
      keys.advSecret,
    ).convert([...hostedPrefix, ...container.details]).bytes;
    if (!_sameBytesInConstantTime(expected, container.hMAC)) {
      return refuse(PairingRefusal.hmacMismatch);
    }
    signed = ADVSignedDeviceIdentity.fromBuffer(container.details);
    details = ADVDeviceIdentity.fromBuffer(signed.details);
  } on InvalidProtocolBufferException {
    return refuse(PairingRefusal.malformed);
  }

  final ourKey = keys.identity.publicKey;
  final accountKey = signed.accountSignatureKey;
  if (accountKey.length != 32 || signed.accountSignature.length != 64) {
    return refuse(PairingRefusal.signatureMismatch);
  }
  final accountPrefix = details.deviceType == ADVEncryptionType.HOSTED
      ? _hostedAccountSignaturePrefix
      : _accountSignaturePrefix;
  final accountSigned = await xeddsaVerify(Uint8List.fromList(accountKey), [
    ...accountPrefix,
    ...signed.details,
    ...ourKey,
  ], Uint8List.fromList(signed.accountSignature));
  if (!accountSigned) return refuse(PairingRefusal.signatureMismatch);

  final deviceSignature = await keys.identity.sign([
    ..._deviceSignaturePrefix,
    ...signed.details,
    ...ourKey,
    ...accountKey,
  ]);
  final fullySigned = signed.deepCopy()..deviceSignature = deviceSignature;
  final account = LinkedAccount(
    phoneNumberJid: success.phoneNumberJid,
    lid: success.lid,
    signedDeviceIdentity: fullySigned,
    platform: success.platform,
    businessName: success.businessName,
  );
  final selfSigned = fullySigned.deepCopy()..clearAccountSignatureKey();
  return PairingAccepted(
    pairDeviceSign(
      request.id,
      keyIndex: details.keyIndex,
      identity: selfSigned.writeToBuffer(),
    ),
    account,
  );
}

bool _sameBytesInConstantTime(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var difference = 0;
  for (var i = 0; i < a.length; i++) {
    difference |= a[i] ^ b[i];
  }
  return difference == 0;
}
