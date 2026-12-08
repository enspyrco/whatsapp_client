// The device's one-time pre-keys: Curve25519 key pairs whose public halves
// wait on WhatsApp's server until a sender takes one to start a Signal
// session, and whose private halves wait here until that session's first
// message arrives. Modelled on whatsmeow 19d6135's prekey store.
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';

import 'signal_address.dart';

final _x25519 = X25519();

/// A one-time pre-key's number: 1 to 0xffffff, since the wire carries three
/// bytes of it.
final class PreKeyId implements Comparable<PreKeyId> {
  const PreKeyId._(this.value);

  final int value;

  static const PreKeyId first = PreKeyId._(1);
  static const int largest = 0xffffff;

  /// The id [value] names, or null when it is out of range.
  static PreKeyId? parse(int value) =>
      value >= 1 && value <= largest ? PreKeyId._(value) : null;

  /// The three big-endian bytes the wire carries.
  Uint8List get wire =>
      Uint8List.fromList([value >> 16 & 0xff, value >> 8 & 0xff, value & 0xff]);

  @override
  int compareTo(PreKeyId other) => value.compareTo(other.value);

  @override
  bool operator ==(Object other) => other is PreKeyId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => '$value';
}

/// One pre-key: its id and its key pair.
final class OneTimePreKey {
  const OneTimePreKey(this.id, this.keyPair, this.publicKey);

  final PreKeyId id;
  final SimpleKeyPair keyPair;

  /// The 32-byte Curve25519 public key the server hands to senders.
  final Uint8List publicKey;

  static Future<OneTimePreKey> generate(PreKeyId id) async =>
      _fromKeyPair(id, await _x25519.newKeyPair());

  static Future<OneTimePreKey> fromPrivateKey(
    PreKeyId id,
    List<int> privateKey,
  ) async => _fromKeyPair(id, await _x25519.newKeyPairFromSeed(privateKey));

  static Future<OneTimePreKey> _fromKeyPair(
    PreKeyId id,
    SimpleKeyPair keyPair,
  ) async => OneTimePreKey(
    id,
    keyPair,
    Uint8List.fromList((await keyPair.extractPublicKey()).bytes),
  );
}

/// The pre-keys this device holds the private halves of, each kept until a
/// message decrypts with it (or, for a given key, until [givenKeyLife]).
///
/// A key is generated and saved before it is uploaded, so a crash between
/// the two never leaves the server holding a key this device has lost. Keys
/// saved but not yet uploaded go out in the next upload, as in whatsmeow.
/// A key [giveTo] made goes to one sender in a retry receipt. It is kept
/// apart from the keys for upload, so no upload can include it and the
/// server can never hand it to anyone else.
///
/// Ids come back: the next id is the one after the last made, wrapping
/// from the largest to 1, skipping any id still held. Every id a sender
/// could still name correctly is held, so none is issued twice while it
/// can work; a sender naming a key since replaced builds on the wrong
/// public key and fails its MAC, which spends nothing.
final class OneTimePreKeys {
  OneTimePreKeys._(this._keys, this._next, this._given, this._lastId);

  /// None yet: the first key will be [PreKeyId.first]. [lastId] narrows the
  /// ids in use, so a test can run out of them; it is not saved, and a
  /// store read back from JSON uses every id.
  factory OneTimePreKeys.none({int lastId = PreKeyId.largest}) {
    RangeError.checkValueInInterval(lastId, 1, PreKeyId.largest, 'lastId');
    return OneTimePreKeys._(const [], PreKeyId.first, const [], lastId);
  }

  /// The keys for upload, in the order made.
  final List<UploadKey> _keys;

  /// Where the search for the next free id starts.
  final PreKeyId _next;

  /// The keys given to one sender directly, in the order given, none in
  /// [_keys].
  final List<GivenKey> _given;

  /// The largest id in use.
  final int _lastId;

  /// How many of the held keys the server has been sent.
  int get uploadedCount => _keys.where((held) => held.uploaded).length;

  late final Map<SignalAddress, int> _givenPerSender = () {
    final counts = <SignalAddress, int>{};
    for (final given in _given) {
      counts.update(given.sender, (count) => count + 1, ifAbsent: () => 1);
    }
    return counts;
  }();

  /// The key numbered [id], or null when this device does not hold it.
  OneTimePreKey? operator [](PreKeyId id) {
    for (final key in [
      for (final held in _keys) held.key,
      for (final given in _given) given.key,
    ]) {
      if (key.id == id) return key;
    }
    return null;
  }

  /// When the key numbered [id] was given directly, or null when it was
  /// not given directly or is not held.
  DateTime? givenAt(PreKeyId id) {
    for (final given in _given) {
      if (given.key.id == id) return given.givenAt;
    }
    return null;
  }

  /// The ids no key holds, from [_next] on, wrapping, each once.
  Iterable<PreKeyId> _freeIds() sync* {
    final held = {
      for (final held in _keys) held.key.id,
      for (final given in _given) given.key.id,
    };
    var id = _next;
    for (var step = 0; step < _lastId; step++) {
      if (!held.contains(id)) yield id;
      id = _after(id);
    }
  }

  PreKeyId _after(PreKeyId id) =>
      id.value >= _lastId ? PreKeyId.first : PreKeyId._(id.value + 1);

  /// Up to [count] keys for the next upload: those saved but never
  /// uploaded, then freshly generated ones, as many as there are free ids.
  /// The returned store holds them all; save it before uploading. Null
  /// when there are none to send.
  Future<(OneTimePreKeys, List<OneTimePreKey>)?> nextUpload(int count) async {
    final waiting = [
      for (final held in _keys)
        if (!held.uploaded) held.key,
    ].take(count).toList();
    // With no id free, _freeIds would walk the whole id space to say so.
    final room = _lastId - _keys.length - _given.length;
    final fresh = [
      for (final id in _freeIds().take(min(count - waiting.length, room)))
        await OneTimePreKey.generate(id),
    ];
    final batch = [...waiting, ...fresh];
    if (batch.isEmpty) return null;
    return (
      OneTimePreKeys._(
        [..._keys, for (final key in fresh) (key: key, uploaded: false)],
        fresh.isEmpty ? _next : _after(fresh.last.id),
        _given,
        _lastId,
      ),
      batch,
    );
  }

  /// Why a key can't be given to [sender] now, or null when one can.
  GivenKeyRefusal? refusalFor(
    SignalAddress sender, {
    GivenKeyLimits limits = defaultGivenKeyLimits,
  }) {
    if (_keys.length + _given.length >= _lastId) {
      return GivenKeyRefusal.idsFull;
    }
    if (_given.length >= limits.overall) return GivenKeyRefusal.deviceLimit;
    if ((_givenPerSender[sender] ?? 0) >= limits.perSender) {
      return GivenKeyRefusal.senderLimit;
    }
    return null;
  }

  /// A fresh key to give [sender] directly, in a retry receipt, at [now]:
  /// whatsmeow's GenOnePreKey, within [limits]. The returned store holds
  /// it; save it before the key goes out.
  Future<KeyOffer> giveTo(
    SignalAddress sender,
    DateTime now, {
    GivenKeyLimits limits = defaultGivenKeyLimits,
  }) async {
    if (refusalFor(sender, limits: limits) case final refusal?) {
      return KeyNotGiven(refusal);
    }
    // refusalFor found fewer keys held than ids, so one is free.
    final key = await OneTimePreKey.generate(_freeIds().first);
    return KeyGiven(
      OneTimePreKeys._(_keys, _after(key.id), [
        ..._given,
        (key: key, sender: sender, givenAt: now),
      ], _lastId),
      key,
    );
  }

  /// The server accepted the keys numbered [ids].
  OneTimePreKeys uploaded(Iterable<PreKeyId> ids) {
    final accepted = ids.toSet();
    return OneTimePreKeys._(
      [
        for (final held in _keys)
          accepted.contains(held.key.id)
              ? (key: held.key, uploaded: true)
              : held,
      ],
      _next,
      _given,
      _lastId,
    );
  }

  /// Without the key numbered [id]: a sender used it, and it must never
  /// work again.
  OneTimePreKeys without(PreKeyId id) => OneTimePreKeys._(
    [
      for (final held in _keys)
        if (held.key.id != id) held,
    ],
    _next,
    [
      for (final given in _given)
        if (given.key.id != id) given,
    ],
    _lastId,
  );

  /// Without the directly given keys held for [givenKeyLife] or longer at
  /// [now], and their ids, oldest first; the same store when none are.
  (OneTimePreKeys, List<PreKeyId>) retireGiven(DateTime now) {
    final cutoff = now.subtract(givenKeyLife);
    final retired = [
      for (final given in _given)
        if (!given.givenAt.isAfter(cutoff)) given.key.id,
    ];
    if (retired.isEmpty) return (this, retired);
    return (
      OneTimePreKeys._(_keys, _next, [
        for (final given in _given)
          if (given.givenAt.isAfter(cutoff)) given,
      ], _lastId),
      retired,
    );
  }

  /// Reads what [toJson] wrote.
  static Future<OneTimePreKeys> fromJson(JsonObject json) async {
    PreKeyId id(int value, String field) =>
        PreKeyId.parse(value) ??
        (throw JsonFieldException(field, 'a pre-key id'));
    final next = id(json.integer('next'), 'next');
    final seen = <PreKeyId>{};
    Future<OneTimePreKey> read(String field, JsonObject entry) async {
      final key = await OneTimePreKey.fromPrivateKey(
        id(entry.integer('id'), 'id'),
        _privateKey(entry),
      );
      if (!seen.add(key.id)) {
        throw JsonFieldException(field, 'ids held once');
      }
      return key;
    }

    final keys = <UploadKey>[
      for (final entry in json.objects('keys'))
        (key: await read('keys', entry), uploaded: entry.boolean('uploaded')),
    ];
    final given = <GivenKey>[
      for (final entry in json.objects('givenDirectly'))
        (
          key: await read('givenDirectly', entry),
          sender:
              SignalAddress.parse(entry.string('sender')) ??
              (throw JsonFieldException('sender', 'a Signal address')),
          givenAt: DateTime.fromMillisecondsSinceEpoch(
            entry.integer('givenAt'),
            isUtc: true,
          ),
        ),
    ];
    return OneTimePreKeys._(
      List.unmodifiable(keys),
      next,
      List.unmodifiable(given),
      PreKeyId.largest,
    );
  }

  Future<JsonObject> toJson() async => JsonObject.of({
    'next': _next.value,
    'keys': [
      for (final held in _keys)
        {...await _entry(held.key), 'uploaded': held.uploaded},
    ],
    'givenDirectly': [
      for (final given in _given)
        {
          ...await _entry(given.key),
          'sender': '${given.sender}',
          'givenAt': given.givenAt.millisecondsSinceEpoch,
        },
    ],
  });

  static Future<Map<String, Object?>> _entry(OneTimePreKey key) async => {
    'id': key.id.value,
    'privateKey': base64.encode(await key.keyPair.extractPrivateKeyBytes()),
  };
}

/// A key for upload, and whether the server has accepted it.
typedef UploadKey = ({OneTimePreKey key, bool uploaded});

/// A key given to one sender directly, and when: the moment its public
/// half was offered, not an expiry.
typedef GivenKey = ({
  OneTimePreKey key,
  SignalAddress sender,
  DateTime givenAt,
});

/// How many directly given keys may be held at once: per sender device,
/// and for this device. At a limit nothing is made and nothing retired;
/// the caller waits for a key to be used or to age out.
typedef GivenKeyLimits = ({int perSender, int overall});

/// Two full runs of retry tries from one device; ~1.8 MB of keys held.
const GivenKeyLimits defaultGivenKeyLimits = (perSender: 8, overall: 16384);

/// Why no key could be given.
enum GivenKeyRefusal {
  /// The sender holds its share of [GivenKeyLimits.perSender]: it ages out.
  senderLimit,

  /// The device holds [GivenKeyLimits.overall]: it ages out.
  deviceLimit,

  /// Every pre-key id is held: only a used or retired key frees one.
  idsFull,
}

/// What [OneTimePreKeys.giveTo] answered.
sealed class KeyOffer {
  const KeyOffer();
}

/// [key] goes to the sender; [held] is the store that holds it.
final class KeyGiven extends KeyOffer {
  const KeyGiven(this.held, this.key);

  final OneTimePreKeys held;
  final OneTimePreKey key;
}

/// No key, for [refusal]; the store is unchanged.
final class KeyNotGiven extends KeyOffer {
  const KeyNotGiven(this.refusal);

  final GivenKeyRefusal refusal;
}

/// How long a directly given key stays usable. The retry receipt carrying
/// it can wait up to 30 days in an offline sender's queue on WhatsApp's
/// server before the sender reads it and writes back with the key; the
/// extra day is margin. The sender's answer waiting in this device's own
/// queue is covered by retiring only after the offline queue has ended.
const givenKeyLife = Duration(days: 31);

Uint8List _privateKey(JsonObject entry) {
  final Uint8List bytes;
  try {
    bytes = base64.decode(entry.string('privateKey'));
  } on FormatException {
    throw JsonFieldException('privateKey', 'base64');
  }
  if (bytes.length != 32) {
    throw JsonFieldException('privateKey', '32 bytes of base64');
  }
  return bytes;
}
