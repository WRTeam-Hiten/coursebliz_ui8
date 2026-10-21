// ────────────────────────────────────────────────────────────────
// AppDashedBorder
// A rounded box with Figma's dashed stroke: `dash` drawn, `dash` skipped,
// stroked inside the box like Figma's "inside" stroke. Figma fits the dashes
// to each straight edge and each corner on its own: the pattern is stretched
// a hair so a whole number of dashes fills it, with a dash centered on both
// of its ends, instead of the outline ending on a stub. Drawn the same way.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A dashed rounded outline (and optional fill) around a child.
class AppDashedBorder extends StatelessWidget {
  /// Draws the dashed outline around [child].
  const AppDashedBorder({
    required this.color,
    required this.radius,
    required this.dash,
    super.key,
    this.fill,
    this.child,
  });

  /// The dash color.
  final Color color;

  /// The corner radius.
  final double radius;

  /// Length of one dash, which is also the gap after it.
  final double dash;

  /// Painted inside the outline, under the dashes.
  final Color? fill;

  /// The content inside the outline.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: color,
        radius: radius,
        dash: dash,
        fill: fill,
      ),
      child: child,
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({
    required this.color,
    required this.radius,
    required this.dash,
    required this.fill,
  });

  final Color color;
  final double radius;
  final double dash;
  final Color? fill;

  @override
  void paint(Canvas canvas, Size size) {
    const thickness = AppStroke.thin;
    final outer = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final fillColor = fill;
    if (fillColor != null) {
      canvas.drawRRect(outer, Paint()..color = fillColor);
    }

    // The stroke sits inside the box, so its centre line is half a stroke in.
    final line = outer.deflate(thickness / 2);
    final corner = Radius.circular(radius - thickness / 2);
    final c = corner.x;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness;

    // Clockwise from the top-left, each straight edge then the corner after it.
    final segments = [
      Path()
        ..moveTo(line.left + c, line.top)
        ..lineTo(line.right - c, line.top),
      Path()
        ..moveTo(line.right - c, line.top)
        ..arcToPoint(Offset(line.right, line.top + c), radius: corner),
      Path()
        ..moveTo(line.right, line.top + c)
        ..lineTo(line.right, line.bottom - c),
      Path()
        ..moveTo(line.right, line.bottom - c)
        ..arcToPoint(Offset(line.right - c, line.bottom), radius: corner),
      Path()
        ..moveTo(line.right - c, line.bottom)
        ..lineTo(line.left + c, line.bottom),
      Path()
        ..moveTo(line.left + c, line.bottom)
        ..arcToPoint(Offset(line.left, line.bottom - c), radius: corner),
      Path()
        ..moveTo(line.left, line.bottom - c)
        ..lineTo(line.left, line.top + c),
      Path()
        ..moveTo(line.left, line.top + c)
        ..arcToPoint(Offset(line.left + c, line.top), radius: corner),
    ];
    for (final segment in segments) {
      paintFittedDashes(canvas, segment, paint, dash);
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color ||
      old.radius != radius ||
      old.dash != dash ||
      old.fill != fill;
}

// Strokes `segment` in dashes of length `dash` the way Figma fits them: the
// pattern is stretched a hair so a whole number of dashes fills the segment, a
// dash is centered on each end and on every period in between, so the middle
// of an odd-numbered segment is a gap. Shared by the dashed border and the
// dashed line.
void paintFittedDashes(Canvas canvas, Path segment, Paint paint, double dash) {
  for (final metric in segment.computeMetrics()) {
    final count = math.max(1, (metric.length / (dash * 2)).round());
    final period = metric.length / count;
    for (var i = 0; i <= count; i++) {
      final from = math.max<double>(0, i * period - period / 4);
      final to = math.min(metric.length, i * period + period / 4);
      canvas.drawPath(metric.extractPath(from, to), paint);
    }
  }
}
