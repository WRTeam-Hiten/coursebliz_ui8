// ────────────────────────────────────────────────────────────────
// SplashFoxMark
// The Foxora fox mark and the soft glow behind it, drawn from the splash
// sequence's frame (see splash_motion.dart): each of its five pieces is traced
// as an outline, liquid rises inside them, and once it has landed (squashed
// from its feet) the swoosh at the lower right flicks like a tail.
//
// The mark is drawn from the SVG's path data at full size, so a finished mark
// is the SVG's own drawing. The glow paints beyond the mark's box.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:foxora/features/splash/constants/fox_mark_paths.dart';
import 'package:foxora/features/splash/constants/splash_constants.dart';
import 'package:foxora/features/splash/widgets/splash_motion.dart';
import 'package:foxora/utils/svg_path_data.dart';

class SplashFoxMark extends StatelessWidget {
  const SplashFoxMark({required this.frame, required this.color, super.key});

  final ValueListenable<SplashFrame> frame;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SplashConstants.markWidth,
      height: SplashConstants.markHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _GlowPainter(frame: frame, color: color),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: _MarkPainter(frame: frame, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter({required this.frame, required this.color})
    : super(repaint: frame);

  final ValueListenable<SplashFrame> frame;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final current = frame.value;
    if (current.glowOpacity <= 0) return;

    final center = size.center(Offset.zero);
    final radius = SplashConstants.glowRadius * current.glowScale;
    final strength =
        SplashConstants.glowAlpha * current.glowOpacity.clamp(0.0, 1.0);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = ui.Gradient.radial(center, radius, [
          color.withValues(alpha: strength),
          color.withValues(alpha: 0),
        ]),
    );
  }

  @override
  bool shouldRepaint(_GlowPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.frame != frame;
}

// The mark's five pieces as paths, read once from their path data, with the
// contours of each ready to be traced.
class _FoxMark {
  _FoxMark._();

  static final List<Path> pieces = [
    for (final data in FoxMarkPaths.data) SvgPathData.parse(data),
  ];
  static final List<List<ui.PathMetric>> _contours = [
    for (final piece in pieces) piece.computeMetrics().toList(),
  ];
  static final List<double> _lengths = [
    for (final contours in _contours)
      contours.fold(0, (total, contour) => total + contour.length),
  ];

  // The first [share] (0 to 1) of piece [index]'s outline, drawn from where it
  // starts.
  static Path traced(int index, double share) {
    var remaining = _lengths[index] * share;
    final traced = Path();
    for (final contour in _contours[index]) {
      if (remaining <= 0) break;
      final length = math.min(contour.length, remaining);
      traced.addPath(contour.extractPath(0, length), Offset.zero);
      remaining -= length;
    }
    return traced;
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.frame, required this.color})
    : super(repaint: frame);

  final ValueListenable<SplashFrame> frame;
  final Color color;

  // The fox is squashed from its feet.
  static const Offset _feet = Offset(
    SplashConstants.markWidth / 2,
    SplashConstants.markHeight,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final current = frame.value;

    canvas
      ..save()
      ..translate(_feet.dx, _feet.dy)
      ..scale(current.markScaleX, current.markScaleY)
      ..translate(-_feet.dx, -_feet.dy);

    _paintOutline(canvas, current);
    _paintFill(canvas, current);

    canvas.restore();
  }

  void _paintOutline(Canvas canvas, SplashFrame current) {
    if (current.outlineOpacity <= 0) return;

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = SplashConstants.outlineWidth
      ..strokeJoin = StrokeJoin.round
      ..color = color.withValues(alpha: current.outlineOpacity);
    for (var i = 0; i < current.outline.length; i++) {
      if (current.outline[i] > 0) {
        canvas.drawPath(_FoxMark.traced(i, current.outline[i]), stroke);
      }
    }
  }

  void _paintFill(Canvas canvas, SplashFrame current) {
    if (current.fill <= 0) return;

    final fill = Paint()..color = color;
    canvas.save();
    // Once it is full there is no surface left to clip to.
    if (current.fill < 1) canvas.clipPath(_liquid(current));
    for (var i = 0; i < _FoxMark.pieces.length; i++) {
      if (i == FoxMarkPaths.tailIndex) {
        canvas
          ..save()
          ..translate(
            SplashConstants.tailPivot.dx,
            SplashConstants.tailPivot.dy,
          )
          ..rotate(current.tailAngle)
          ..translate(
            -SplashConstants.tailPivot.dx,
            -SplashConstants.tailPivot.dy,
          )
          ..drawPath(_FoxMark.pieces[i], fill)
          ..restore();
      } else {
        canvas.drawPath(_FoxMark.pieces[i], fill);
      }
    }
    canvas.restore();
  }

  // Everything under the liquid's wavy surface.
  Path _liquid(SplashFrame current) {
    const margin = SplashConstants.fillMargin;
    const left = -margin;
    const right = SplashConstants.markWidth + margin;
    const bottom = SplashConstants.markHeight + 2 * margin;
    // The surface starts just below the mark and ends just above it.
    const empty = SplashConstants.markHeight + margin;
    const full = -margin;

    final surface = empty + (full - empty) * current.fill;
    final height =
        SplashConstants.fillWaveHeight *
        (1 - current.fill * SplashConstants.fillWaveCalm);

    final path = Path()..moveTo(left, bottom);
    for (var x = left; x < right; x += SplashConstants.fillWaveStep) {
      path.lineTo(x, surface + _wave(x, current.fillPhase, height));
    }
    return path
      ..lineTo(right, surface + _wave(right, current.fillPhase, height))
      ..lineTo(right, bottom)
      ..close();
  }

  static double _wave(double x, double phase, double height) =>
      height * math.sin(x * SplashConstants.fillWaveLength + phase);

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.frame != frame;
}
