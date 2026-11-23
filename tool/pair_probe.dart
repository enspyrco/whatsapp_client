// Connects to WhatsApp as a fresh, unlinked device, prints every node the
// server sends until the pair-device request, acknowledges it, prints the
// first pairing QR code's text, and disconnects. Nothing is linked: no
// phone scans anything.
//
//   dart run tool/pair_probe.dart
import 'dart:async';
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/pairing/device_pairing.dart';
import 'package:is_whatsapp_linked_device/src/pairing/pairing_stanzas.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';

Future<void> main() async {
  final keys = await DeviceKeys.generate();
  final connection = await WhatsAppConnection.open(
    noiseKey: keys.noiseKey,
    payload: await keys.registrationPayload(),
  );
  stdout.writeln('handshake complete');
  unawaited(connection.ended.then((end) => stdout.writeln('ended: $end')));

  await for (final node in connection.nodes.timeout(
    const Duration(seconds: 30),
  )) {
    stdout.writeln('<- $node');
    if (PairingRequest.parse(node) case PairDeviceRequest(
      :final id,
      :final refs,
    )) {
      await connection.send(acknowledgement(id));
      stdout.writeln(
        'acknowledged; ${refs.length} pairing refs. The first code:',
      );
      stdout.writeln(await pairingQrCode(refs.first, keys));
      // Give the server a moment to object to the acknowledgement.
      await Future<void>.delayed(const Duration(seconds: 2));
      break;
    }
  }
  await connection.close();
}
