// A real decoder judges the drawing: the half-blocks are turned back into
// pixels and zbarimg reads them, so a swapped half or a missing quiet zone
// fails here rather than in front of a phone.
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/pairing/device_pairing.dart';
import 'package:is_whatsapp_linked_device/src/registration/registration.dart';
import 'package:test/test.dart';

import '../tool/terminal_qr_code.dart';

final RegExp _escape = RegExp('\x1b\\[[0-9;]*m');

/// The pixel rows [drawn] shows, dark as true, two per line of text.
List<List<bool>> _pixels(String drawn) => [
  for (final line in drawn.split('\n').map((l) => l.replaceAll(_escape, '')))
    for (final half in [
      const {'▀', '█'},
      const {'▄', '█'},
    ])
      [for (final character in line.split('')) half.contains(character)],
];

/// [pixels] as a plain PBM image, each pixel [scale] by [scale].
String _pbm(List<List<bool>> pixels, {int scale = 4}) {
  final rows = [
    for (final row in pixels)
      for (var i = 0; i < scale; i++)
        [
          for (final dark in row)
            for (var j = 0; j < scale; j++) dark ? '1' : '0',
        ].join(' '),
  ];
  return 'P1\n${pixels.first.length * scale} ${rows.length}\n'
      '${rows.join('\n')}\n';
}

/// [pixels] inside a dark frame [width] wide: the drawing as it looks on a
/// dark-themed terminal, whose own background gives no quiet zone.
List<List<bool>> _onDarkTerminal(List<List<bool>> pixels, {int width = 6}) {
  final across = pixels.first.length + 2 * width;
  final edge = List.filled(width, true);
  return [
    for (var i = 0; i < width; i++) List.filled(across, true),
    for (final row in pixels) [...edge, ...row, ...edge],
    for (var i = 0; i < width; i++) List.filled(across, true),
  ];
}

Future<String> _decode(String drawn, Directory directory) async {
  final image = File('${directory.path}/code.pbm')
    ..writeAsStringSync(_pbm(_onDarkTerminal(_pixels(drawn))));
  final result = await Process.run('zbarimg', ['--raw', '-q', image.path]);
  expect(result.exitCode, 0, reason: '${result.stderr}');
  return '${result.stdout}'.trimRight();
}

void main() {
  final zbar = Process.runSync('which', ['zbarimg']).exitCode == 0;
  late Directory directory;
  setUp(() => directory = Directory.systemTemp.createTempSync('qr'));
  tearDown(() => directory.deleteSync(recursive: true));

  test('a pairing code decodes back to its text and fits 80 columns', () async {
    // A ref as long as the server's, with real keys around it.
    final code = await pairingQrCode(
      '2@${'A' * 96}',
      await DeviceKeys.generate(),
    );
    final drawn = terminalQrCode(code);

    final widest = drawn
        .split('\n')
        .map((line) => line.replaceAll(_escape, '').runes.length)
        .reduce((a, b) => a > b ? a : b);
    expect(widest, lessThanOrEqualTo(80));
    expect(await _decode(drawn, directory), code);
  }, skip: zbar ? false : 'zbarimg is not installed');

  test('every line resets the colours it set', () {
    for (final line in terminalQrCode('x').split('\n')) {
      expect(line, startsWith('\x1b[30;107m'));
      expect(line, endsWith('\x1b[0m'));
    }
  });
}
