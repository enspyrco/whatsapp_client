// The device's one-time pre-keys: Curve25519 key pairs whose public halves
// wait on WhatsApp's server until a sender takes one to start a Signal
// session, and whose private halves wait here until that session's first
// message arrives. Modelled on whatsmeow 19d6135's prekey store.
import 'dart:convert';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:cryptography/cryptography.dart';

final _x25519 = X25519();

/// A one-time pre-key's number: 1 to 0xffffff, since the wire carries three
/// bytes of it.
final class PreKeyId implements Comparable<PreKeyId> {
  const PreKeyId._(this.value);

  final int value;

  static const PreKeyId first = PreKeyId._(1);
  static const int _largest = 0xffffff;

  /// The id [value] names, or null when it is out of range.
  static PreKeyId? parse(int value) =>
      value >= 1 && value <= _largest ? PreKeyId._(value) : null;

  /// The id after this one. Throws once all 16,777,215 are used: a device
  /// that has spent them has run for centuries, and should re-link.
  PreKeyId get next => switch (parse(value + 1)) {
    final next? => next,
    null => throw StateError('every pre-key id is used'),
  };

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

/// The pre-keys this device holds the private halves of, oldest first, and
/// how far through them the server has been sent.
///
/// A key is generated and saved before it is uploaded, so a crash between
/// the two never leaves the server holding a key this device has lost. Keys
/// saved but not yet uploaded go out in the next upload, as in whatsmeow.
/// A key [giveDirectly] made goes to one sender in a retry receipt. It is
/// kept apart from the keys for upload, so no upload can include it and the
/// server can never hand it to anyone else.
final class OneTimePreKeys {
  OneTimePreKeys._(
    this._keys,
    this._next,
    this._uploadedThrough,
    this._givenDirectly,
  );

  /// None yet: the first key will be [PreKeyId.first].
  factory OneTimePreKeys.none() =>
      OneTimePreKeys._(const [], PreKeyId.first, null, const []);

  /// The keys for upload, sorted by id, all below [_next].
  final List<OneTimePreKey> _keys;

  /// The id the next generated key gets. Ids are never reused, even after
  /// a key is spent, so a stale sender can never name a different key.
  final PreKeyId _next;

  /// The last id the server accepted, or null before the first upload.
  final PreKeyId? _uploadedThrough;

  /// The keys given to one sender directly, sorted by id, all below
  /// [_next] and none in [_keys], each with when it was given.
  final List<GivenKey> _givenDirectly;

  /// How many of the held keys the server has been sent.
  int get uploadedCount => _keys.where(_isUploaded).length;

  bool _isUploaded(OneTimePreKey key) {
    final through = _uploadedThrough;
    return through != null && key.id.compareTo(through) <= 0;
  }

  /// The key numbered [id], or null when this device does not hold it.
  OneTimePreKey? operator [](PreKeyId id) {
    for (final key in [..._keys, for (final g in _givenDirectly) g.key]) {
      if (key.id == id) return key;
    }
    return null;
  }

  /// When the key numbered [id] was given directly, or null when it was
  /// not given directly or is not held.
  DateTime? givenAt(PreKeyId id) {
    for (final given in _givenDirectly) {
      if (given.key.id == id) return given.givenAt;
    }
    return null;
  }

  /// [count] keys for the next upload: those saved but never uploaded, then
  /// freshly generated ones. The returned store holds them all; save it
  /// before uploading.
  Future<(OneTimePreKeys, List<OneTimePreKey>)> nextUpload(int count) async {
    final batch = [
      for (final key in _keys)
        if (!_isUploaded(key)) key,
    ].take(count).toList();
    var next = _next;
    final fresh = <OneTimePreKey>[];
    while (batch.length + fresh.length < count) {
      fresh.add(await OneTimePreKey.generate(next));
      next = next.next;
    }
    return (
      OneTimePreKeys._(
        [..._keys, ...fresh],
        next,
        _uploadedThrough,
        _givenDirectly,
      ),
      [...batch, ...fresh],
    );
  }

  /// A fresh key to give one sender directly, in a retry receipt, at
  /// [now]: whatsmeow's GenOnePreKey. The returned store holds it; save
  /// it before the key goes out.
  Future<(OneTimePreKeys, OneTimePreKey)> giveDirectly(DateTime now) async {
    final key = await OneTimePreKey.generate(_next);
    return (
      OneTimePreKeys._(_keys, _next.next, _uploadedThrough, [
        ..._givenDirectly,
        (key: key, givenAt: now),
      ]),
      key,
    );
  }

  /// The server accepted every key up to and including [last].
  OneTimePreKeys uploadedThrough(PreKeyId last) =>
      OneTimePreKeys._(_keys, _next, switch (_uploadedThrough) {
        final before? when before.compareTo(last) > 0 => before,
        _ => last,
      }, _givenDirectly);

  /// Without the key numbered [id]: a sender used it, and it must never
  /// work again.
  OneTimePreKeys without(PreKeyId id) => OneTimePreKeys._(
    [
      for (final key in _keys)
        if (key.id != id) key,
    ],
    _next,
    _uploadedThrough,
    [
      for (final given in _givenDirectly)
        if (given.key.id != id) given,
    ],
  );

  /// Without the directly given keys held for [givenKeyLife] or longer at
  /// [now], and their ids, oldest first; the same store when none are.
  (OneTimePreKeys, List<PreKeyId>) retireGiven(DateTime now) {
    final cutoff = now.subtract(givenKeyLife);
    final retired = [
      for (final given in _givenDirectly)
        if (!given.givenAt.isAfter(cutoff)) given.key.id,
    ];
    if (retired.isEmpty) return (this, retired);
    return (
      OneTimePreKeys._(_keys, _next, _uploadedThrough, [
        for (final given in _givenDirectly)
          if (given.givenAt.isAfter(cutoff)) given,
      ]),
      retired,
    );
  }

  /// Reads what [toJson] wrote. A directly given key saved before give
  /// times were kept reads as given at [now], the latest it can have been.
  static Future<OneTimePreKeys> fromJson(
    JsonObject json, {
    DateTime Function() now = DateTime.now,
  }) async {
    PreKeyId id(int value, String field) =>
        PreKeyId.parse(value) ??
        (throw JsonFieldException(field, 'a pre-key id'));
    final next = id(json.integer('next'), 'next');
    Future<List<OneTimePreKey>> read(
      String field,
      List<JsonObject> entries,
    ) async {
      final keys = <OneTimePreKey>[];
      for (final entry in entries) {
        final private = _privateKey(entry);
        keys.add(
          await OneTimePreKey.fromPrivateKey(
            id(entry.integer('id'), 'id'),
            private,
          ),
        );
      }
      for (final (index, key) in keys.indexed) {
        if (key.id.compareTo(next) >= 0 ||
            (index > 0 && key.id.compareTo(keys[index - 1].id) <= 0)) {
          throw JsonFieldException(field, 'ids rising and below next');
        }
      }
      return List.unmodifiable(keys);
    }

    final keys = await read('keys', json.objects('keys'));
    final givenEntries = json.objectsOrNull('givenDirectly') ?? const [];
    final givenKeys = await read('givenDirectly', givenEntries);
    final forUpload = {for (final key in keys) key.id};
    if (givenKeys.any((key) => forUpload.contains(key.id))) {
      throw JsonFieldException('givenDirectly', 'ids not also in keys');
    }
    late final loadedAt = now();
    final givenDirectly = List<GivenKey>.unmodifiable([
      for (final (index, key) in givenKeys.indexed)
        (
          key: key,
          givenAt: switch (givenEntries[index].integerOrNull('givenAt')) {
            final ms? => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
            null => loadedAt,
          },
        ),
    ]);
    final through = json.integerOrNull('uploadedThrough');
    return OneTimePreKeys._(
      keys,
      next,
      through == null ? null : id(through, 'uploadedThrough'),
      givenDirectly,
    );
  }

  Future<JsonObject> toJson() async => JsonObject.of({
    'next': _next.value,
    'uploadedThrough': ?_uploadedThrough?.value,
    'keys': await _entries(_keys),
    if (_givenDirectly.isNotEmpty)
      'givenDirectly': [
        for (final (index, entry) in (await _entries([
          for (final given in _givenDirectly) given.key,
        ])).indexed)
          {
            ...entry,
            'givenAt': _givenDirectly[index].givenAt.millisecondsSinceEpoch,
          },
      ],
  });

  static Future<List<Map<String, Object?>>> _entries(
    List<OneTimePreKey> keys,
  ) async => [
    for (final key in keys)
      {
        'id': key.id.value,
        'privateKey': base64.encode(await key.keyPair.extractPrivateKeyBytes()),
      },
  ];
}

/// A key given to one sender directly, and when: the moment its public
/// half was offered, not an expiry.
typedef GivenKey = ({OneTimePreKey key, DateTime givenAt});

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
