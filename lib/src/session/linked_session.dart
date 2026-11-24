// A linked device's connection after the link: log in with the saved
// credentials, keep the server stocked with pre-keys, mark the device
// active, and stay connected. Ported from whatsmeow 19d6135
// connectionevents.go (handleConnectSuccess), prekeys.go, notification.go
// and keepalive.go.
import 'dart:async';
import 'dart:math';

import '../binary/node.dart';
import '../connection/connection.dart';
import '../connection/info_queries.dart';
import '../pairing/device_credentials.dart';
import '../pairing/device_pairing.dart' show ConnectionOpener;
import '../pairing/linked_account.dart';
import '../pairing/pairing_stanzas.dart';
import '../registration/registration.dart';
import '../signal/one_time_pre_keys.dart';
import 'pre_key_stanzas.dart';

/// Something that happened on a linked session.
sealed class SessionEvent {
  const SessionEvent();
}

/// The server accepted the login.
final class LoggedIn extends SessionEvent {
  const LoggedIn();
}

/// The server refused the login. Reason 401 means the phone removed this
/// device.
final class LoginRefused extends SessionEvent {
  const LoginRefused(this.answer);

  final LoginRejected answer;
}

/// The server said how many pre-keys it holds; [heldHere] is how many this
/// device has uploaded and still holds the private halves of.
final class PreKeysCounted extends SessionEvent {
  const PreKeysCounted({required this.onServer, required this.heldHere});

  final int onServer;
  final int heldHere;
}

/// The server accepted [count] new pre-keys, ids [first] to [last].
final class PreKeysUploaded extends SessionEvent {
  const PreKeysUploaded(this.count, this.first, this.last);

  final int count;
  final PreKeyId first;
  final PreKeyId last;
}

/// The server accepted that this device is active.
final class MarkedActive extends SessionEvent {
  const MarkedActive();
}

/// A node this session does not handle yet, already acknowledged when it
/// was a notification.
final class NodeUnhandled extends SessionEvent {
  const NodeUnhandled(this.node);

  final Node node;
}

/// Something the session does for itself failed; the connection stays up.
final class SessionTrouble extends SessionEvent {
  const SessionTrouble(this.doing, this.error);

  /// What it was doing, in words.
  final String doing;
  final Exception error;
}

/// The connection ended; nothing more follows.
final class SessionEnded extends SessionEvent {
  const SessionEnded(this.end);

  final ConnectionEnd end;
}

/// A linked device logged in with its saved credentials.
final class LinkedSession {
  LinkedSession._(this._credentials, this._save, this._sleep, this._random);

  DeviceCredentials _credentials;
  final Future<void> Function(DeviceCredentials credentials) _save;
  final Future<void> Function(Duration duration) _sleep;
  final Random _random;

  final StreamController<SessionEvent> _events = StreamController();
  late final WhatsAppConnection _connection;
  late final InfoQueries _queries;
  Future<void>? _uploading;
  bool _closed = false;

  /// Everything that happens, in order, ending with [SessionEnded].
  Stream<SessionEvent> get events => _events.stream;

  /// Logs in as [credentials]' account, which must be set, saving changed
  /// credentials (new pre-keys) with [save] before the server learns of
  /// them.
  ///
  /// [open] connects to WhatsApp (the real server by default); [sleep]
  /// waits between keep-alive pings (a real timer by default).
  static Future<LinkedSession> start({
    required DeviceCredentials credentials,
    required Future<void> Function(DeviceCredentials credentials) save,
    ConnectionOpener? open,
    Future<void> Function(Duration duration) sleep = _realSleep,
    Random? random,
  }) async {
    final account = credentials.account;
    if (account == null) {
      throw ArgumentError.value(credentials, 'credentials', 'not linked yet');
    }
    final opener =
        open ??
        (payload) => WhatsAppConnection.open(
          noiseKey: credentials.keys.noiseKey,
          payload: payload,
        );
    final source = random ?? Random.secure();
    final session = LinkedSession._(credentials, save, sleep, source);
    final connection = await opener(loginPayload(account));
    session
      .._connection = connection
      .._queries = InfoQueries(connection.send, random: source);
    unawaited(session._read());
    return session;
  }

  /// The account this session is logged in as.
  LinkedAccount get account => _credentials.account!; // checked in start

  /// The credentials as last saved.
  DeviceCredentials get credentials => _credentials;

  /// Closes the connection; [events] ends with [SessionEnded].
  Future<void> close() async {
    _closed = true;
    await _connection.close();
  }

  Future<void> _read() async {
    var loggedIn = false;
    await for (final node in _connection.nodes) {
      if (_queries.takeReply(node)) continue;
      if (!loggedIn) {
        switch (LoginAnswer.parse(node)) {
          case LoginAccepted():
            loggedIn = true;
            _emit(const LoggedIn());
            unawaited(_afterLogin());
            unawaited(_keepAlive());
            continue;
          case final LoginRejected rejected:
            _emit(LoginRefused(rejected));
            await _connection.close();
            continue;
          case null:
            break;
        }
      }
      if (ServerNotification.parse(node) case final notification?) {
        await _send(notification.acknowledgement());
        if (notification.preKeysLeft case final left?) {
          _emit(
            PreKeysCounted(
              onServer: left,
              heldHere: _credentials.oneTimePreKeys.uploadedCount,
            ),
          );
          if (left < preKeyRefillBelow) unawaited(_upload(first: false));
          continue;
        }
      }
      _emit(NodeUnhandled(node));
    }
    _closed = true;
    _queries.abandonAll();
    _emit(SessionEnded(await _connection.ended));
    await _events.close();
  }

  /// whatsmeow's handleConnectSuccess: top up the pre-keys if either side
  /// is short of them, then mark the device active.
  Future<void> _afterLogin() async {
    await _trying('counting the pre-keys on the server', () async {
      final reply = await _queries.request(
        InfoQueryNamespace.encrypt,
        InfoQueryType.get,
        children: preKeyCountQuery(),
      );
      final onServer = preKeyCountOf(reply) ?? (throw InfoQueryError(reply));
      final heldHere = _credentials.oneTimePreKeys.uploadedCount;
      _emit(PreKeysCounted(onServer: onServer, heldHere: heldHere));
      if (onServer < preKeyRefillBelow || heldHere < preKeyRefillBelow) {
        await _upload(first: onServer == 0 && heldHere == 0);
      }
    });
    await _trying('marking the device active', () async {
      await _queries.request(
        InfoQueryNamespace.passive,
        InfoQueryType.set,
        children: markActive(),
      );
      _emit(const MarkedActive());
    });
  }

  /// One upload at a time: a second request while one runs waits for it
  /// and sends nothing, since the first leaves the server stocked.
  Future<void> _upload({required bool first}) {
    final running = _uploading;
    if (running != null) return running;
    final upload = _trying(
      'uploading pre-keys',
      () => _uploadBatch(first),
    ).whenComplete(() => _uploading = null);
    return _uploading = upload;
  }

  Future<void> _uploadBatch(bool first) async {
    final (held, batch) = await _credentials.oneTimePreKeys.nextUpload(
      first ? firstPreKeyBatchSize : preKeyBatchSize,
    );
    await _keep(_credentials.withOneTimePreKeys(held));
    await _queries.request(
      InfoQueryNamespace.encrypt,
      InfoQueryType.set,
      children: await preKeyUpload(_credentials.keys, batch),
    );
    await _keep(
      _credentials.withOneTimePreKeys(held.uploadedThrough(batch.last.id)),
    );
    _emit(PreKeysUploaded(batch.length, batch.first.id, batch.last.id));
  }

  Future<void> _keep(DeviceCredentials credentials) async {
    await _save(credentials);
    _credentials = credentials;
  }

  /// whatsmeow's keepAliveLoop: an empty `w:p` iq every 20 to 30 seconds.
  Future<void> _keepAlive() async {
    while (true) {
      await _sleep(Duration(milliseconds: 20000 + _random.nextInt(10000)));
      if (_closed) return;
      await _trying('pinging the server', () async {
        await _queries.request(InfoQueryNamespace.keepAlive, InfoQueryType.get);
      });
    }
  }

  /// Work started before the end can finish after it; its events are
  /// dropped, since [SessionEnded] is last.
  void _emit(SessionEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  Future<void> _send(Node node) async {
    try {
      await _connection.send(node);
    } on Exception catch (error) {
      _emit(SessionTrouble('sending ${node.tag}', error));
    }
  }

  Future<void> _trying(String doing, Future<void> Function() action) async {
    try {
      await action();
    } on InfoQueryUnanswered {
      // The connection ended; SessionEnded says so.
    } on Exception catch (error) {
      if (!_closed) _emit(SessionTrouble(doing, error));
    }
  }
}

Future<void> _realSleep(Duration duration) => Future<void>.delayed(duration);
