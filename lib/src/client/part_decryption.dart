// One `<enc>` part through the Signal receiver: parse its ciphertext by
// kind, then decrypt it in the sender's session.
import '../pairing/device_credentials.dart';
import '../signal/key_agreement.dart';
import '../signal/signal_decrypter.dart';
import '../signal/signal_session.dart';
import '../signal/signal_wire.dart';
import 'incoming_message.dart';

/// Decrypts a direct (pkmsg or msg) part in [session], or throws
/// [SignalDecryptException]. Never changes anything: what to keep is in
/// the result.
typedef PartDecrypter = Future<Decrypted> Function(
  SessionRecord? session,
  EncryptedPart part,
);

/// The receiver for [credentials]' keys. [credentials] is called for each
/// one-time pre-key lookup, so a key dropped since is not found.
Future<PartDecrypter> signalPartDecrypter(
  DeviceCredentials Function() credentials,
) async {
  final keys = credentials().keys;
  final decrypter = SignalDecrypter(
    identity: keys.identity,
    signedPreKeyId: keys.signedPreKeyId,
    signedPreKey: await X25519KeyPair.of(keys.signedPreKey),
    oneTimePreKey: (id) async => switch (credentials().oneTimePreKeys[id]) {
      final key? => X25519KeyPair.of(key.keyPair),
      null => null,
    },
  );
  return (SessionRecord? session, EncryptedPart part) =>
      decryptPart(decrypter, session, part);
}

Future<Decrypted> decryptPart(
  SignalDecrypter decrypter,
  SessionRecord? session,
  EncryptedPart part,
) async {
  switch (part.kind) {
    case EncryptionKind.preKeyMessage:
      if (PreKeySignalMessage.usesKyber(part.ciphertext)) {
        throw const SignalDecryptException(
          DecryptFailure.unsupported,
          'a Kyber (PQXDH) pre-key message',
        );
      }
      final message =
          PreKeySignalMessage.parse(part.ciphertext) ??
          (throw const SignalDecryptException(DecryptFailure.malformed));
      return decrypter.decryptPreKeyMessage(session, message);
    case EncryptionKind.message:
      final message =
          SignalMessage.parse(part.ciphertext) ??
          (throw const SignalDecryptException(DecryptFailure.malformed));
      return decrypter.decryptMessage(session, message);
    case EncryptionKind.senderKeyMessage:
      throw const SignalDecryptException(
        DecryptFailure.unsupported,
        'a group sender-key message',
      );
  }
}
