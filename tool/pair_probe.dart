// Connects to WhatsApp as a fresh, unlinked device, prints every node the
// server sends until the pair-device request, prints the first pairing QR
// string, and disconnects. Nothing is linked: no phone scans anything.
//
//   dart run tool/pair_probe.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/connection/connection.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';

Future<void> main() async {
  final keys = await UnpairedDeviceKeys.generate();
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
    final pairDevice = _child(node, 'pair-device');
    if (pairDevice == null) continue;
    final refs = [
      for (final ref in _children(pairDevice))
        if (ref.content case BytesContent(:final bytes)) utf8.decode(bytes),
    ];
    stdout.writeln('${refs.length} pairing refs; the first QR string is:');
    final noisePublic = (await keys.noiseKey.extractPublicKey()).bytes;
    stdout.writeln(
      [
        refs.first,
        base64.encode(noisePublic),
        base64.encode(keys.identity.publicKey),
        base64.encode(keys.advSecret),
      ].join(','),
    );
    break;
  }
  await connection.close();
}

List<Node> _children(Node node) => switch (node.content) {
  ChildrenContent(:final children) => children,
  BytesContent() || ValueContent() || null => const [],
};

Node? _child(Node node, String tag) {
  for (final child in _children(node)) {
    if (child.tag == tag) return child;
  }
  return null;
}
