// ────────────────────────────────────────────────────────────────
// AppDashedDivider
// Figma's 0.5 dashed line (`dash` drawn, `dash` skipped, fitted to the line
// like AppDashedBorder's edges). Like AppHairline it takes no layout height: Figma's
// line sits on the seam between its neighbors, drawn over the 0.5 above it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_dashed_border.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A horizontal dashed line that fits whole dashes into its width.
class AppDashedDivider extends StatelessWidget {
  /// Draws the dashed line in [color].
  const AppDashedDivider({required this.color, required this.dash, super.key});

  /// The dash color.
  final Color color;

  /// Length of one dash, which is also the gap after it.
  final double dash;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 0),
      painter: _DashedLinePainter(color: color, dash: dash),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color, required this.dash});

  final Color color;
  final double dash;

  @override
  void paint(Canvas canvas, Size size) {
    const thickness = AppStroke.hairline;
    // The stroke's centre line is half a stroke above the seam.
    const y = -thickness / 2;
    paintFittedDashes(
      canvas,
      Path()
        ..moveTo(0, y)
        ..lineTo(size.width, y),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = thickness,
      dash,
    );
  }

  @override
  bool shouldRepaint(_DashedLinePainter old) =>
      old.color != color || old.dash != dash;
}
