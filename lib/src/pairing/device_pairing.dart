// Linking a fresh device to a phone by QR code, from the registration
// handshake to the first login. Ported from whatsmeow 19d6135 pair.go,
// qrchan.go and the 515 branch of connectionevents.go.
import 'dart:async';
import 'dart:convert';

import '../connection/connection.dart';
import '../proto/waWa6/WAWebProtobufsWa6.pb.dart';
import '../registration/registration.dart';
import 'device_credentials.dart';
import 'account.dart';
import 'pair_success.dart';
import 'pairing_stanzas.dart';

/// whatsmeow's PairClientOtherWebClient: the type a WEB client with an
/// UNKNOWN platform shows the phone.
const String _qrClientType = '9';

/// How long each QR code is shown: the first for a minute, the rest for 20
/// seconds each, as WhatsApp Web does.
Duration qrCodeLifetime({required bool first}) =>
    first ? const Duration(seconds: 60) : const Duration(seconds: 20);

/// The text of the QR code for [ref]: what the phone's camera reads.
Future<String> pairingQrCode(String ref, DeviceKeys keys) async {
  final noise = (await keys.noiseKey.extractPublicKey()).bytes;
  final parts = [
    ref,
    base64.encode(noise),
    base64.encode(keys.identity.publicKey),
    base64.encode(keys.advSecret),
    _qrClientType,
  ];
  return 'https://wa.me/settings/linked_devices#${parts.join(',')}';
}

/// Something that happened while linking.
sealed class PairingEvent {
  const PairingEvent();
}

/// Show [code] as a QR code until the next one arrives, [validFor] from now.
final class QrCodeReady extends PairingEvent {
  const QrCodeReady(this.code, this.validFor);

  final String code;
  final Duration validFor;
}

/// The phone linked this device to [account], the credentials are saved,
/// and the device logged in with them.
final class DeviceLinked extends PairingEvent {
  const DeviceLinked(this.account);

  final Account account;
}

/// Linking stopped; nothing more follows.
sealed class PairingFailed extends PairingEvent {
  const PairingFailed();
}

/// No phone scanned any of the codes in time.
final class QrCodesExpired extends PairingFailed {
  const QrCodesExpired();
}

/// The phone's pair-success did not check out, and the server was told why.
final class PairingRefusedHere extends PairingFailed {
  const PairingRefusedHere(this.refusal);

  final PairingRefusal refusal;
}

/// The connection ended before linking finished. When [account] is set the
/// phone did link the device and the credentials were saved, but the first
/// login did not happen.
final class PairingConnectionLost extends PairingFailed {
  const PairingConnectionLost(this.end, {this.account});

  final ConnectionEnd end;
  final Account? account;
}

/// The server refused the first login with the new credentials.
final class FirstLoginRejected extends PairingFailed {
  const FirstLoginRejected(this.answer);

  final LoginRejected answer;
}

/// Opens a connection that logs in with [payload].
typedef ConnectionOpener = Future<WhatsAppConnection> Function(
  ClientPayload payload,
);

/// Links a fresh device with [keys] to whichever phone scans its QR code,
/// saving the credentials with [save] before telling the server the device
/// accepts the link.
///
/// [nameOnPhone] is what the phone lists the device as under Linked
/// devices. [open] connects to WhatsApp (the real server by default);
/// [sleep] waits out each QR code's lifetime (a real timer by default).
Stream<PairingEvent> linkDevice({
  required DeviceKeys keys,
  required Future<void> Function(DeviceCredentials credentials) save,
  String nameOnPhone = linkedDeviceName,
  ConnectionOpener? open,
  Future<void> Function(Duration duration) sleep = _sleep,
}) {
  final events = StreamController<PairingEvent>();
  final opener =
      open ??
      (payload) =>
          WhatsAppConnection.open(noiseKey: keys.noiseKey, payload: payload);
  unawaited(
    _DevicePairing(
      keys,
      nameOnPhone,
      save,
      opener,
      sleep,
      events.add,
    ).run().then((_) {}, onError: events.addError).whenComplete(events.close),
  );
  return events.stream;
}

Future<void> _sleep(Duration duration) => Future<void>.delayed(duration);

final class _DevicePairing {
  _DevicePairing(
    this._keys,
    this._nameOnPhone,
    this._save,
    this._open,
    this._sleep,
    this._emit,
  );

  final DeviceKeys _keys;
  final String _nameOnPhone;
  final Future<void> Function(DeviceCredentials) _save;
  final ConnectionOpener _open;
  final Future<void> Function(Duration) _sleep;
  final void Function(PairingEvent) _emit;

  /// Completes to stop the QR codes being shown now.
  Completer<void> _stopCodes = Completer();
  bool _failed = false;

  Future<void> run() async {
    final connection = await _open(
      await _keys.registrationPayload(nameOnPhone: _nameOnPhone),
    );
    final Account? account;
    try {
      account = await _pair(connection);
    } finally {
      _stopShowingCodes();
      await connection.close();
    }
    if (_failed) return;

    final end = await connection.ended;
    if (account == null || end is! StreamErrorEnd || end.code != 515) {
      _fail(PairingConnectionLost(end, account: account));
      return;
    }
    final login = await _open(loginPayload(account));
    try {
      await _logIn(login, account);
    } finally {
      await login.close();
    }
  }

  /// Reads the registration connection until it ends, answering the pairing
  /// requests on it, and gives back the account if the phone linked one.
  Future<Account?> _pair(WhatsAppConnection connection) async {
    Account? account;
    await for (final node in connection.nodes) {
      switch (PairingRequest.parse(node)) {
        case PairDeviceRequest(:final id, :final refs):
          await connection.send(acknowledgement(id));
          _stopShowingCodes();
          unawaited(_showCodes(refs, connection, _stopCodes = Completer()));
        case final PairSuccessStanza request:
          _stopShowingCodes();
          switch (await answerPairSuccess(request, _keys)) {
            case PairingRefused(:final reply, :final refusal):
              await connection.send(reply);
              _fail(PairingRefusedHere(refusal));
              return null;
            case PairingAccepted(:final reply, account: final linked):
              try {
                await _save(DeviceCredentials(_keys, account: linked));
              } on Exception {
                await connection.send(
                  pairError(request.id, PairingRefusal.malformed),
                );
                rethrow;
              }
              account = linked;
              await connection.send(reply);
          }
        case null:
          break;
      }
    }
    return account;
  }

  /// After the link the server asks for a fresh connection (stream error
  /// 515); the device logs in on it as itself for the first time.
  Future<void> _logIn(WhatsAppConnection connection, Account account) async {
    await for (final node in connection.nodes) {
      switch (LoginAnswer.parse(node)) {
        case LoginAccepted():
          _emit(DeviceLinked(account));
          return;
        case final LoginRejected rejected:
          _fail(FirstLoginRejected(rejected));
          return;
        case null:
          break;
      }
    }
    _fail(PairingConnectionLost(await connection.ended, account: account));
  }

  Future<void> _showCodes(
    List<String> refs,
    WhatsAppConnection connection,
    Completer<void> stop,
  ) async {
    for (final (index, ref) in refs.indexed) {
      if (stop.isCompleted) return;
      final lifetime = qrCodeLifetime(first: index == 0);
      _emit(QrCodeReady(await pairingQrCode(ref, _keys), lifetime));
      await Future.any([_sleep(lifetime), stop.future]);
    }
    if (stop.isCompleted) return;
    _fail(const QrCodesExpired());
    await connection.close();
  }

  void _stopShowingCodes() {
    if (!_stopCodes.isCompleted) _stopCodes.complete();
  }

  void _fail(PairingFailed failure) {
    if (_failed) return;
    _failed = true;
    _emit(failure);
  }
}
