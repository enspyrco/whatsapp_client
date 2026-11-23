import 'package:qr/qr.dart';

/// Black on bright white whatever the terminal's own colours are: a phone
/// camera may not read a code drawn inverted on a dark theme.
const String _blackOnWhite = '\x1b[30;107m';
const String _reset = '\x1b[0m';

/// The light border the QR specification asks for, in modules.
const int _quietZone = 4;

/// [text] as a QR code drawn with Unicode half-blocks, one line per two
/// rows of modules, so it shows in a terminal over SSH.
String terminalQrCode(String text) {
  final image = QrImage(
    QrCode(
      payload: QrPayload.fromString(text),
      // The lowest level keeps the code small enough for 80 columns; a
      // screen held up to a camera has no smudges to correct.
      errorCorrectLevel: QrErrorCorrectLevel.low,
    ),
  );
  final size = image.moduleCount;
  bool dark(int row, int column) =>
      row >= 0 &&
      row < size &&
      column >= 0 &&
      column < size &&
      image.isDark(row, column);

  final lines = <String>[];
  for (var row = -_quietZone; row < size + _quietZone; row += 2) {
    final line = StringBuffer(_blackOnWhite);
    for (var column = -_quietZone; column < size + _quietZone; column++) {
      line.write(switch ((dark(row, column), dark(row + 1, column))) {
        (false, false) => ' ',
        (true, false) => '▀',
        (false, true) => '▄',
        (true, true) => '█',
      });
    }
    line.write(_reset);
    lines.add('$line');
  }
  return lines.join('\n');
}
