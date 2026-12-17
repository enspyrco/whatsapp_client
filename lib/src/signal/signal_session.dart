// A Signal session with one other device, as both halves of the cipher
// read and step it, and as it is stored. Ported from go.mau.fi/libsignal
// v0.2.3 state/record/SessionState.go and SessionRecord.go.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';

import 'json_bytes.dart';
import 'key_agreement.dart';
import 'one_time_pre_keys.dart';
import 'ratchet_keys.dart';

/// How many skipped messages' keys a chain keeps: maxMessageKeys.
const int maxKeptMessageKeys = 2000;

/// How many receiving chains a session keeps: maxReceiverChains.
const int maxReceiverChains = 5;

/// How many replaced sessions a record keeps: archivedStatesMaxLength.
const int maxArchivedSessions = 40;

/// The keys for one of the other device's ratchet keys, and the keys of
/// the messages on it that were skipped and have not arrived yet.
final class ReceiverChain {
  const ReceiverChain(this.theirRatchetKey, this.chainKey, this.skipped);

  final Uint8List theirRatchetKey;
  final ChainKey chainKey;
  final List<MessageKeys> skipped;

  static ReceiverChain fromJson(JsonObject json) {
    final skipped = json.objects('skipped');
    if (skipped.length > maxKeptMessageKeys) {
      throw JsonFieldException.at(
        json.path.named('skipped'),
        const WantedPhrase('at most $maxKeptMessageKeys'),
      );
    }
    return ReceiverChain(
      json.value('theirRatchetKey').asBytes(32),
      ChainKey.fromJson(json.object('chainKey')),
      List.unmodifiable(skipped.map(MessageKeys.fromJson)),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'theirRatchetKey': base64.encode(theirRatchetKey),
    'chainKey': chainKey.toJson(),
    'skipped': [for (final keys in skipped) keys.toJson()],
  });
}

/// Which of the other device's pre-keys this device started the session
/// with. Every message is sent as a pre-key message carrying these until
/// the other device's first message arrives in the session.
final class PendingPreKey {
  const PendingPreKey(this.preKeyId, this.signedPreKeyId, this.baseKey);

  /// The one-time pre-key taken, or null when the bundle had none.
  final PreKeyId? preKeyId;
  final int signedPreKeyId;

  /// This device's base key public key, 32 bytes.
  final Uint8List baseKey;

  static PendingPreKey fromJson(JsonObject json) {
    final id = json.integerOrNull('preKeyId');
    final preKeyId = id == null ? null : PreKeyId.parse(id);
    if (id != null && preKeyId == null) {
      throw JsonFieldException.at(
        json.path.named('preKeyId'),
        const WantedPhrase('a pre-key id'),
      );
    }
    return PendingPreKey(
      preKeyId,
      json.integer('signedPreKeyId'),
      json.value('baseKey').asBytes(32),
    );
  }

  JsonObject toJson() => JsonObject.of({
    if (preKeyId case final id?) 'preKeyId': id.value,
    'signedPreKeyId': signedPreKeyId,
    'baseKey': base64.encode(baseKey),
  });
}

/// One session with one other device.
final class SessionState {
  const SessionState({
    required this.rootKey,
    required this.localIdentity,
    required this.remoteIdentity,
    required this.baseKey,
    required this.remoteRegistrationId,
    required this.senderRatchet,
    required this.senderChain,
    required this.previousCounter,
    required this.receiverChains,
    this.pendingPreKey,
  });

  final Uint8List rootKey;

  /// This device's identity public key.
  final Uint8List localIdentity;

  /// The other device's identity public key.
  final Uint8List remoteIdentity;

  /// The base key of the pre-key message that set this up: the other
  /// device's when it started the session, this device's when it did.
  final Uint8List baseKey;
  final int remoteRegistrationId;

  /// This device's current ratchet key: the signed pre-key until the first
  /// message arrives, in a session the other device started.
  final X25519KeyPair senderRatchet;
  final ChainKey senderChain;
  final int previousCounter;

  /// Oldest first.
  final List<ReceiverChain> receiverChains;

  /// Set while this device has started the session and heard nothing back.
  final PendingPreKey? pendingPreKey;

  /// This state with the given fields replaced; [acknowledged] clears
  /// [pendingPreKey].
  SessionState copyWith({
    Uint8List? rootKey,
    X25519KeyPair? senderRatchet,
    ChainKey? senderChain,
    int? previousCounter,
    List<ReceiverChain>? receiverChains,
    bool acknowledged = false,
  }) => SessionState(
    rootKey: rootKey ?? this.rootKey,
    localIdentity: localIdentity,
    remoteIdentity: remoteIdentity,
    baseKey: baseKey,
    remoteRegistrationId: remoteRegistrationId,
    senderRatchet: senderRatchet ?? this.senderRatchet,
    senderChain: senderChain ?? this.senderChain,
    previousCounter: previousCounter ?? this.previousCounter,
    receiverChains: receiverChains ?? this.receiverChains,
    pendingPreKey: acknowledged ? null : pendingPreKey,
  );

  ReceiverChain? chainFor(Uint8List theirRatchetKey) {
    for (final chain in receiverChains) {
      if (bytesEqual(chain.theirRatchetKey, theirRatchetKey)) return chain;
    }
    return null;
  }

  SessionState replacingChain(ReceiverChain chain) => copyWith(
    receiverChains: [
      for (final c in receiverChains)
        bytesEqual(c.theirRatchetKey, chain.theirRatchetKey) ? chain : c,
    ],
  );

  static Future<SessionState> fromJson(JsonObject json) async {
    final chains = json.objects('receiverChains');
    if (chains.length > maxReceiverChains) {
      throw JsonFieldException.at(
        json.path.named('receiverChains'),
        const WantedPhrase('at most $maxReceiverChains'),
      );
    }
    final previousCounter = json.integer('previousCounter');
    if (previousCounter < 0) {
      throw JsonFieldException.at(
        json.path.named('previousCounter'),
        const WantedPhrase('a counter of 0 or more'),
      );
    }
    final pending = json.objectOrNull('pendingPreKey');
    return SessionState(
      rootKey: json.value('rootKey').asBytes(32),
      localIdentity: json.value('localIdentity').asBytes(32),
      remoteIdentity: json.value('remoteIdentity').asBytes(32),
      baseKey: json.value('baseKey').asBytes(32),
      remoteRegistrationId: json.integer('remoteRegistrationId'),
      senderRatchet: await X25519KeyPair.fromPrivateKey(
        json.value('senderRatchet').asBytes(32),
      ),
      senderChain: ChainKey.fromJson(json.object('senderChain')),
      previousCounter: previousCounter,
      receiverChains: List.unmodifiable(chains.map(ReceiverChain.fromJson)),
      pendingPreKey: pending == null ? null : PendingPreKey.fromJson(pending),
    );
  }

  /// The ratchet's private key is in it: store it owner-only.
  JsonObject toJson() => JsonObject.of({
    'rootKey': base64.encode(rootKey),
    'localIdentity': base64.encode(localIdentity),
    'remoteIdentity': base64.encode(remoteIdentity),
    'baseKey': base64.encode(baseKey),
    'remoteRegistrationId': remoteRegistrationId,
    'senderRatchet': base64.encode(senderRatchet.privateKey),
    'senderChain': senderChain.toJson(),
    'previousCounter': previousCounter,
    'receiverChains': [for (final chain in receiverChains) chain.toJson()],
    if (pendingPreKey case final pending?) 'pendingPreKey': pending.toJson(),
  });
}

/// The current session with a device, and the sessions it replaced,
/// newest first, which a late message may still need.
final class SessionRecord {
  const SessionRecord(this.current, [this.archived = const []]);

  final SessionState current;
  final List<SessionState> archived;

  Iterable<SessionState> get all => [current, ...archived];

  /// [state] becomes current and the old current is archived.
  SessionRecord replacedBy(SessionState state, {SessionState? dropping}) {
    final archived = [
      current,
      for (final old in this.archived)
        if (!identical(old, dropping)) old,
    ];
    return SessionRecord(
      state,
      List.unmodifiable(archived.take(maxArchivedSessions)),
    );
  }

  static Future<SessionRecord> fromJson(JsonObject json) async {
    final archived = json.objects('archived');
    if (archived.length > maxArchivedSessions) {
      throw JsonFieldException.at(
        json.path.named('archived'),
        const WantedPhrase('at most $maxArchivedSessions'),
      );
    }
    return SessionRecord(
      await SessionState.fromJson(json.object('current')),
      List.unmodifiable([
        for (final state in archived) await SessionState.fromJson(state),
      ]),
    );
  }

  JsonObject toJson() => JsonObject.of({
    'current': current.toJson(),
    'archived': [for (final state in archived) state.toJson()],
  });
}

bool bytesEqual(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
