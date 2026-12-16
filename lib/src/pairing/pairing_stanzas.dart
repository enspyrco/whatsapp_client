// The iq stanzas of QR pairing, read from and written to binary nodes here
// and nowhere else. Ported from whatsmeow 19d6135 pair.go.
import 'dart:typed_data';

import '../binary/jid.dart';
import '../binary/node.dart';

/// The server's own address, `@s.whatsapp.net`.
const UserAtServerJid serverJid = UserAtServerJid('', JidServer.user);

/// The id that pairs an iq request with its reply.
extension type const IqId(String wire) {}

/// An iq from the server that drives pairing.
sealed class PairingRequest {
  const PairingRequest(this.id);

  final IqId id;

  /// The request [node] carries, or null when it is not one: not an iq from
  /// the server with a single pair-device or pair-success child.
  static PairingRequest? parse(Node node) {
    // wire-ok: the stanza tag, read where the node arrives
    if (node.tag != 'iq') return null;
    if (node.attributes['from'] != const JidValue(serverJid)) return null;
    final id = _text(node, 'id');
    if (id == null || node.children.length != 1) return null;
    final request = node.children.single;
    return switch (request.tag) {
      'pair-device' => PairDeviceRequest._(IqId(id), [
        for (final ref in request.children)
          // wire-ok: the child tag that holds one QR reference
          if (ref.tag == 'ref')
            if (ref.content case BytesContent(:final bytes))
              String.fromCharCodes(bytes),
      ]),
      'pair-success' => _pairSuccess(IqId(id), request),
      _ => null,
    };
  }
}

/// The server asks for a QR code: each ref goes into one code, shown in turn.
final class PairDeviceRequest extends PairingRequest {
  const PairDeviceRequest._(super.id, this.refs);

  final List<String> refs;
}

/// The phone scanned the code and the server says so, well formed or not.
sealed class PairSuccessStanza extends PairingRequest {
  const PairSuccessStanza(super.id);
}

/// The phone scanned the code; the server passes on what it sent.
final class PairSuccessRequest extends PairSuccessStanza {
  const PairSuccessRequest._(
    super.id, {
    required this.deviceIdentity,
    required this.phoneNumberJid,
    required this.lid,
    required this.platform,
    required this.businessName,
  });

  /// An ADVSignedDeviceIdentityHMAC.
  final Uint8List deviceIdentity;
  final DeviceJid phoneNumberJid;
  final DeviceJid lid;
  final String platform;
  final String? businessName;
}

/// A pair-success missing a part this client needs; it is answered with an
/// error.
final class MalformedPairSuccess extends PairSuccessStanza {
  const MalformedPairSuccess._(super.id);
}

PairSuccessStanza _pairSuccess(IqId id, Node request) {
  final identity = request.child('device-identity')?.content;
  final device = request.child('device');
  final jid = device?.attributes['jid'];
  final lid = device?.attributes['lid'];
  final platform = request.child('platform');
  if (identity is! BytesContent || jid is! JidValue || lid is! JidValue) {
    return MalformedPairSuccess._(id);
  }
  final (phoneJid, lidJid) = (jid.jid, lid.jid);
  if (phoneJid is! DeviceJid ||
      phoneJid.domain != JidDomain.whatsapp ||
      lidJid is! DeviceJid ||
      lidJid.domain != JidDomain.lid) {
    return MalformedPairSuccess._(id);
  }
  return PairSuccessRequest._(
    id,
    deviceIdentity: identity.bytes,
    phoneNumberJid: phoneJid,
    lid: lidJid,
    platform: switch (platform) {
      final platform? => _text(platform, 'name') ?? '',
      null => '',
    },
    businessName: switch (request.child('biz')) {
      final biz? => _text(biz, 'name'),
      null => null,
    },
  );
}

String? _text(Node node, String attribute) =>
    switch (node.attributes[attribute]) {
      TextValue(:final text) => text,
      JidValue() || null => null,
    };

/// The empty result that acknowledges [id].
Node acknowledgement(IqId id) => Node(
  'iq',
  attributes: {
    'to': const JidValue(serverJid),
    'id': TextValue(id.wire),
    'type': const TextValue('result'),
  },
);

/// The reply to a pair-success: the device identity with this device's
/// signature added and the account's key removed.
Node pairDeviceSign(
  IqId id, {
  required int keyIndex,
  required List<int> identity,
}) => Node(
  'iq',
  attributes: {
    'to': const JidValue(serverJid),
    'type': const TextValue('result'),
    'id': TextValue(id.wire),
  },
  content: ChildrenContent([
    Node(
      'pair-device-sign',
      content: ChildrenContent([
        Node(
          'device-identity',
          attributes: {'key-index': TextValue('$keyIndex')},
          content: BytesContent(identity),
        ),
      ]),
    ),
  ]),
);

/// The server's answer to a login payload.
sealed class LoginAnswer {
  const LoginAnswer();

  /// The answer [node] is, or null when it is some other node.
  static LoginAnswer? parse(Node node) => switch (node.tag) {
    'success' => const LoginAccepted(),
    'failure' => LoginRejected(int.tryParse(_text(node, 'reason') ?? ''), node),
    _ => null,
  };
}

final class LoginAccepted extends LoginAnswer {
  const LoginAccepted();
}

final class LoginRejected extends LoginAnswer {
  const LoginRejected(this.code, this.node);

  /// The `reason` attribute, when it is a number.
  final int? code;
  final Node node;

  /// What [code] means, when it is one whatsmeow names.
  LoginRefusalReason? get reason => LoginRefusalReason.parse(code);

  /// This device's credentials will never log in again.
  bool get deviceRemoved => reason?.logsOut ?? false;

  @override
  String toString() {
    final description = reason?.description;
    return description == null
        ? 'reason ${code ?? 'none given'}'
        : 'reason $code: $description';
  }
}

/// Why the server refused a login, by the codes whatsmeow names in its
/// `ConnectFailureReason`.
enum LoginRefusalReason {
  generic(400, 'refused for no reason given'),
  loggedOut(401, 'logged out from another device', logsOut: true),
  temporarilyBanned(402, 'account temporarily banned'),
  mainDeviceGone(403, 'primary device was logged out', logsOut: true),
  clientOutdated(405, 'client is out of date: whatsAppWebVersion is too old'),
  unknownLogout(406, 'logged out for unknown reason', logsOut: true),
  badUserAgent(409, 'client user agent was rejected'),
  internalServerError(500, 'internal server error', tryAgain: true),
  serviceUnavailable(503, 'service unavailable', tryAgain: true);

  const LoginRefusalReason(
    this.code,
    this.description, {
    this.logsOut = false,
    this.tryAgain = false,
  });

  final int code;
  final String description;

  /// Whether the credentials are dead, as whatsmeow's `IsLoggedOut`.
  final bool logsOut;

  /// Whether the trouble is the server's own, so the same login can work
  /// later: the reasons whatsmeow reconnects after.
  final bool tryAgain;

  /// The reason [code] names, or null for one whatsmeow does not name.
  static LoginRefusalReason? parse(int? code) {
    for (final reason in values) {
      if (reason.code == code) return reason;
    }
    return null;
  }
}

/// Why this device refuses a pair-success, with the code and text the
/// server is told.
enum PairingRefusal {
  malformed(500, 'internal-error'),
  hmacMismatch(401, 'hmac-mismatch'),
  signatureMismatch(401, 'signature-mismatch');

  const PairingRefusal(this.code, this.text);

  final int code;
  final String text;
}

/// The error reply that refuses the pair-success [id].
Node pairError(IqId id, PairingRefusal refusal) => Node(
  'iq',
  attributes: {
    'to': const JidValue(serverJid),
    'type': const TextValue('error'),
    'id': TextValue(id.wire),
  },
  content: ChildrenContent([
    Node(
      'error',
      attributes: {
        'code': TextValue('${refusal.code}'),
        'text': TextValue(refusal.text),
      },
    ),
  ]),
);
