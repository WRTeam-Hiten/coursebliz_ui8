// ────────────────────────────────────────────────────────────────
// AppThemeWavePainter
// Internal to AppThemeWave (not exported from the widgets barrel): paints the
// screen as it was with the spreading wave cut out of it.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Paints the old screen with the wave cut out of it. The wave is two wavy
/// circles around the origin, the film's slightly the bigger: outside it the old
/// screen, between the two the film, inside the smaller one nothing (the live
/// app shows there).
class AppThemeWavePainter extends CustomPainter {
  /// Paints [image] with the wave of [wave]'s progress cut out around
  /// [origin], its film in [film].
  AppThemeWavePainter({
    required this.image,
    required this.origin,
    required this.wave,
    required this.film,
  }) : super(repaint: wave);

  /// How long the wave takes to pour out of the Dark Mode switch, grow into
  /// a wavy blob with its film just ahead of the edge, and cover the screen.
  static const Duration duration = Duration(milliseconds: 1100);
  // Slow to leave the switch, quick across the screen, long to settle.
  static const Curve _spread = Cubic(0.5, 0, 0.18, 1);
  // The drop starts as big as the switch is tall (Figma's toggle is 22).
  static const double _startRadius = 11;
  // How far past the farthest corner the edge ends up, so the ripples there
  // are off screen too.
  static const double _endMargin = 34;
  // The edge is drawn with this many points.
  static const int _points = 110;
  // The ripples in the edge swell then flatten (`sin(pi * progress^bell)`) up
  // to this many logical pixels, never more than this share of the radius so a
  // small drop stays round. The finer ripples only show once the radius is
  // past `_fineFrom`, fully by `_fineFrom + _fineSpan`.
  static const double _rippleMax = 38;
  static const double _rippleBell = 0.6;
  static const double _rippleShare = 0.16;
  static const double _fineFrom = 40;
  static const double _fineSpan = 200;
  // The ripples, each a travelling sine around the edge: lobes around the
  // circle, share of the ripple, how fast it travels (radians per second,
  // negative runs the other way), where it starts, and whether it is one of
  // the fine ones.
  static const List<
    ({int lobes, double weight, double speed, double phase, bool fine})
  >
  _ripples = [
    (lobes: 4, weight: 0.5, speed: 5.2, phase: 0, fine: false),
    (lobes: 7, weight: 0.36, speed: -7.6, phase: 1.3, fine: true),
    (lobes: 11, weight: 0.26, speed: 9.4, phase: 2.1, fine: true),
  ];
  // The film's width, in logical pixels at most, swelling then thinning the
  // same way, and rippling a little itself so it is not a ring.
  static const double _filmMax = 17;
  static const double _filmBell = 0.45;
  static const double _filmBase = 0.65;
  static const double _filmRipple = 0.35;
  static const int _filmLobes = 3;
  static const double _filmSpeed = 4.2;

  /// The screen as it was before the switch.
  final ui.Image image;

  /// Where the wave starts, in the painter's coordinates.
  final Offset origin;

  /// The wave's progress, 0 to 1 over [duration].
  final Animation<double> wave;

  /// The film's color.
  final Color film;

  @override
  void paint(Canvas canvas, Size size) {
    final progress = wave.value;
    final seconds = progress * duration.inMilliseconds / 1000;

    // The radius that covers the screen from the origin, so the edge leaves
    // through the farthest corner.
    final reach =
        [
          Offset.zero,
          Offset(size.width, 0),
          Offset(0, size.height),
          Offset(size.width, size.height),
        ].map((corner) => (corner - origin).distance).reduce(math.max) +
        _endMargin;
    final radius =
        _startRadius + (reach - _startRadius) * _spread.transform(progress);

    // The ripples and the film swell then flatten, so the edge is round as a
    // drop, wavy while it spreads and clean again as it leaves.
    final ripple = math.min(
      _rippleMax * _bell(progress, _rippleBell),
      radius * _rippleShare,
    );
    final fine = ((radius - _fineFrom) / _fineSpan).clamp(0.0, 1.0);
    final filmWidth = _filmMax * _bell(progress, _filmBell);

    final hole = Path();
    final rim = Path();
    for (var i = 0; i < _points; i++) {
      final angle = i / _points * 2 * math.pi;
      final edge = math.max<double>(
        radius + ripple * _ripple(angle, seconds, fine),
        1,
      );
      final filmEdge =
          edge +
          filmWidth *
              (_filmBase +
                  _filmRipple *
                      math.sin(
                        _filmLobes * angle - seconds * _filmSpeed,
                      ));
      final direction = Offset(math.cos(angle), math.sin(angle));
      final holePoint = origin + direction * edge;
      final rimPoint = origin + direction * filmEdge;
      if (i == 0) {
        hole.moveTo(holePoint.dx, holePoint.dy);
        rim.moveTo(rimPoint.dx, rimPoint.dy);
      } else {
        hole.lineTo(holePoint.dx, holePoint.dy);
        rim.lineTo(rimPoint.dx, rimPoint.dy);
      }
    }
    hole.close();
    rim.close();

    final screen = Offset.zero & size;
    canvas
      ..save()
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(screen)
          ..addPath(rim, Offset.zero),
      )
      ..drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        screen,
        Paint(),
      )
      ..restore()
      ..drawPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addPath(rim, Offset.zero)
          ..addPath(hole, Offset.zero),
        Paint()..color = film,
      );
  }

  // 0 at both ends, 1 at the swell between: sin(pi * progress^bell).
  static double _bell(double progress, double bell) =>
      math.sin(math.pi * math.pow(progress, bell));

  // The edge's wobble at [angle], between about -1 and 1: the ripples added up,
  // the fine ones scaled by [fine].
  static double _ripple(double angle, double seconds, double fine) {
    var sum = 0.0;
    for (final r in _ripples) {
      sum +=
          r.weight *
          (r.fine ? fine : 1) *
          math.sin(r.lobes * angle + seconds * r.speed + r.phase);
    }
    return sum;
  }

  @override
  bool shouldRepaint(AppThemeWavePainter oldDelegate) =>
      image != oldDelegate.image ||
      origin != oldDelegate.origin ||
      film != oldDelegate.film;
}
