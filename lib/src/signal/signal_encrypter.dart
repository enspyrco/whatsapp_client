// The sending half of a Signal session: start one from another device's
// pre-key bundle, and encrypt messages in a session either side started.
// Ported from go.mau.fi/libsignal v0.2.3 session/Session.go
// (ProcessBundle), ratchet/Ratchet.go (CalculateSenderSession) and
// session/SessionCipher.go (Encrypt).
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import '../crypto/xeddsa.dart';
import 'key_agreement.dart';
import 'one_time_pre_keys.dart';
import 'ratchet_keys.dart';
import 'signal_session.dart';
import 'signal_wire.dart';

final _aesCbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);

/// Another device's published keys, its signed pre-key signed by its
/// identity key.
final class PreKeyBundle {
  const PreKeyBundle._({
    required this.registrationId,
    required this.identityKey,
    required this.signedPreKeyId,
    required this.signedPreKey,
    required this.oneTimePreKey,
  });

  final int registrationId;

  /// The device's identity public key, 32 bytes.
  final Uint8List identityKey;
  final int signedPreKeyId;

  /// 32 bytes.
  final Uint8List signedPreKey;

  /// One of the device's one-time pre-keys, or null when it had none left.
  final ({PreKeyId id, Uint8List key})? oneTimePreKey;

  /// The bundle, or null when a key is not 32 bytes or [signature] is not
  /// [identityKey]'s over [signedPreKey].
  static Future<PreKeyBundle?> verify({
    required int registrationId,
    required Uint8List identityKey,
    required int signedPreKeyId,
    required Uint8List signedPreKey,
    required Uint8List signature,
    ({PreKeyId id, Uint8List key})? oneTimePreKey,
  }) async {
    if (identityKey.length != 32 ||
        signedPreKey.length != 32 ||
        (oneTimePreKey != null && oneTimePreKey.key.length != 32)) {
      return null;
    }
    final signed = await xeddsaVerify(
      identityKey,
      publicKeyToWire(signedPreKey),
      signature,
    );
    if (!signed) return null;
    return PreKeyBundle._(
      registrationId: registrationId,
      identityKey: identityKey,
      signedPreKeyId: signedPreKeyId,
      signedPreKey: signedPreKey,
      oneTimePreKey: oneTimePreKey,
    );
  }
}

/// What an encryption gives back: the `<enc>` content, whether it is a
/// pre-key message, and the session to save before sending it.
typedef Encrypted = ({
  Uint8List ciphertext,
  bool isPreKeyMessage,
  SessionRecord session,
});

/// This device's keys, as a Signal sender needs them.
final class SignalEncrypter {
  SignalEncrypter({
    required this.identity,
    required this.registrationId,
    Future<X25519KeyPair> Function()? newKeyPair,
  }) : _newKeyPair = newKeyPair ?? X25519KeyPair.generate;

  final KeyAgreement identity;

  /// This device's registration id, which every pre-key message carries.
  final int registrationId;

  final Future<X25519KeyPair> Function() _newKeyPair;

  /// A new session with [bundle]'s device, archiving the current one in
  /// [session]. Messages in it are pre-key messages until the other
  /// device's first message is read in it.
  Future<SessionRecord> startSession(
    SessionRecord? session,
    PreKeyBundle bundle,
  ) async {
    final baseKey = await _newKeyPair();
    final oneTime = bundle.oneTimePreKey;
    final secret = BytesBuilder(copy: false)
      ..add(List.filled(32, 0xff))
      ..add(await identity.agree(bundle.signedPreKey))
      ..add(await baseKey.agree(bundle.identityKey))
      ..add(await baseKey.agree(bundle.signedPreKey));
    if (oneTime != null) secret.add(await baseKey.agree(oneTime.key));
    final derived = await hkdfSha256(
      secret.takeBytes(),
      salt: const [],
      info: 'WhisperText',
      length: 64,
    );
    final ratchet = await _newKeyPair();
    final sending = await stepRoot(
      Uint8List.sublistView(derived, 0, 32),
      bundle.signedPreKey,
      ratchet,
    );
    final state = SessionState(
      rootKey: sending.rootKey,
      localIdentity: identity.publicKey,
      remoteIdentity: bundle.identityKey,
      baseKey: baseKey.publicKey,
      remoteRegistrationId: bundle.registrationId,
      senderRatchet: ratchet,
      senderChain: sending.chainKey,
      previousCounter: 0,
      receiverChains: List.unmodifiable([
        ReceiverChain(
          bundle.signedPreKey,
          ChainKey(Uint8List.sublistView(derived, 32, 64), 0),
          const [],
        ),
      ]),
      pendingPreKey: PendingPreKey(
        oneTime?.id,
        bundle.signedPreKeyId,
        baseKey.publicKey,
      ),
    );
    return session == null ? SessionRecord(state) : session.replacedBy(state);
  }

  /// Encrypts [plaintext] on [session]'s current sending chain.
  Future<Encrypted> encrypt(SessionRecord session, List<int> plaintext) async {
    final state = session.current;
    final keys = await state.senderChain.messageKeys();
    final box = await _aesCbc.encrypt(
      plaintext,
      secretKey: SecretKey(keys.cipherKey),
      nonce: keys.iv,
    );
    final beforeMac = signalMessageBeforeMac(
      ratchetKey: state.senderRatchet.publicKey,
      counter: state.senderChain.index,
      previousCounter: state.previousCounter,
      ciphertext: Uint8List.fromList(box.cipherText),
    );
    final mac = await hmacSha256(keys.macKey, [
      ...publicKeyToWire(state.localIdentity),
      ...publicKeyToWire(state.remoteIdentity),
      ...beforeMac,
    ]);
    final message = Uint8List.fromList([
      ...beforeMac,
      ...mac.sublist(0, signalMacLength),
    ]);
    final pending = state.pendingPreKey;
    return (
      ciphertext: pending == null
          ? message
          : preKeySignalMessageBytes(
              registrationId: registrationId,
              preKeyId: pending.preKeyId,
              signedPreKeyId: pending.signedPreKeyId,
              baseKey: pending.baseKey,
              identityKey: state.localIdentity,
              message: message,
            ),
      isPreKeyMessage: pending != null,
      session: SessionRecord(
        state.copyWith(senderChain: await state.senderChain.next()),
        session.archived,
      ),
    );
  }
}
