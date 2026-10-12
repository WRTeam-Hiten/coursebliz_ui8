// ────────────────────────────────────────────────────────────────
// SvgPathData
// Turns the `d` attribute of an SVG <path> into a Flutter Path, so a drawing
// can be traced, clipped or moved piece by piece, which an SvgPicture cannot.
// Only the absolute commands are understood (M L H V C Z), which is all a
// filled shape exported from Figma uses; anything else throws.
// ────────────────────────────────────────────────────────────────
import 'dart:ui';

class SvgPathData {
  SvgPathData._();

  // A command letter, or a number (with a sign, a fraction and an exponent
  // such as 7.7e-06). A sign or a new command ends a number, so "5.5-3" is two.
  static final RegExp _token = RegExp(
    r'[A-Za-z]|[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
  );
  static final RegExp _isCommand = RegExp(r'^[A-Za-z]$');

  static Path parse(String data) {
    final tokens = [for (final match in _token.allMatches(data)) match[0]!];
    final path = Path();
    var next = 0;
    var command = '';
    var x = 0.0;
    var y = 0.0;
    var startX = 0.0;
    var startY = 0.0;

    double number() {
      if (next >= tokens.length || _isCommand.hasMatch(tokens[next])) {
        throw FormatException('Missing a number in the SVG path', data);
      }
      return double.parse(tokens[next++]);
    }

    while (next < tokens.length) {
      if (_isCommand.hasMatch(tokens[next])) command = tokens[next++];

      switch (command) {
        case 'M':
          x = startX = number();
          y = startY = number();
          path.moveTo(x, y);
          // More pairs after a move are lines.
          command = 'L';
        case 'L':
          x = number();
          y = number();
          path.lineTo(x, y);
        case 'H':
          x = number();
          path.lineTo(x, y);
        case 'V':
          y = number();
          path.lineTo(x, y);
        case 'C':
          final x1 = number();
          final y1 = number();
          final x2 = number();
          final y2 = number();
          x = number();
          y = number();
          path.cubicTo(x1, y1, x2, y2, x, y);
        case 'Z':
          path.close();
          x = startX;
          y = startY;
          // Numbers after a close would need a new command.
          command = '';
        default:
          throw FormatException(
            'Unsupported SVG path command "$command"',
            data,
          );
      }
    }
    return path;
  }
}
