// ────────────────────────────────────────────────────────────────
// ThemeWave
// Wraps the whole app so switching between the light and dark themes pours
// the new one out of the Dark Mode switch: a drop of it grows into a wavy blob
// with a thin brand-colored film running just ahead of its edge, until it has
// covered the screen.
//
// The screen as it was is captured before the switch, the theme is changed
// underneath, and the capture is painted over it with a growing hole in it:
// through the hole is the live app in its new theme (so the switch itself keeps
// moving on its springs), around it the old screen. Taps go straight through to
// the app, and a tap on the switch while a wave is still spreading sends a new
// one back from where that one has got to. A phone set to reduce motion changes
// the theme at once.
//
// It also gives the app the theme it is switching to at once (an inner Theme
// over MaterialApp's own, which fades between the two over 200ms and would show
// the colors half way through inside the hole).
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

import '../../core/constants/theme_constants.dart';

class ThemeWave extends StatefulWidget {
  const ThemeWave({
    super.key,
    required this.light,
    required this.dark,
    required this.child,
  });

  final ThemeData light;
  final ThemeData dark;
  final Widget child;

  // Whether the app is on, or is switching to, its dark theme (whatever chose
  // it: the phone's setting or the Dark Mode switch). Reads the mode GetX was
  // given, not Theme.brightness, which only flips halfway through a fade.
  static bool isDark(BuildContext context) {
    return switch (Get.rootController.themeMode ?? ThemeMode.system) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system =>
        MediaQuery.platformBrightnessOf(context) == Brightness.dark,
    };
  }

  // Switches the app to the other theme, the new one spreading from [origin]
  // (a point in global coordinates, the center of the switch that was tapped).
  // Without an origin, or without a ThemeWave above [context], it just
  // switches.
  static void toggle(BuildContext context, {Offset? origin}) {
    final wave = context.findAncestorStateOfType<_ThemeWaveState>();
    if (wave == null || origin == null) {
      Get.changeThemeMode(isDark(context) ? ThemeMode.light : ThemeMode.dark);
      return;
    }
    wave._toggle(origin);
  }

  @override
  State<ThemeWave> createState() => _ThemeWaveState();
}

class _ThemeWaveState extends State<ThemeWave>
    with SingleTickerProviderStateMixin {
  final GlobalKey _boundaryKey = GlobalKey();

  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: ThemeConstants.themeWaveDuration,
  );

  // The screen as it was; non-null while the wave is spreading.
  ui.Image? _image;
  Offset _origin = Offset.zero;

  // Taps are taken one at a time: one that comes while the last tap's screenshot
  // is still being taken waits for it, then flips the theme the app has by then.
  Future<void> _queue = Future<void>.value();

  @override
  void initState() {
    super.initState();
    _wave.addStatusListener(_onWaveStatus);
  }

  // Every tap switches the theme, even one that lands while the wave of the last
  // tap is still spreading (or has left the screen and is only finishing): it
  // carries on from the screen as it looks at that moment.
  void _toggle(Offset globalOrigin) {
    _queue = _queue.then((_) => _spread(globalOrigin));
  }

  Future<void> _spread(Offset globalOrigin) async {
    if (!mounted) return;

    final next = ThemeWave.isDark(context) ? ThemeMode.light : ThemeMode.dark;
    if (MediaQuery.disableAnimationsOf(context)) {
      Get.changeThemeMode(next);
      return;
    }

    // The screen as it is now, the wave of an earlier tap in it if one is still
    // running.
    final image = await _capture();
    if (!mounted) {
      image?.dispose();
      return;
    }
    final box = context.findRenderObject();
    if (image == null || box is! RenderBox) {
      image?.dispose();
      Get.changeThemeMode(next);
      return;
    }

    final replaced = _image;
    setState(() {
      _image = image;
      _origin = box.globalToLocal(globalOrigin);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => replaced?.dispose());
    Get.changeThemeMode(next);

    // From 0 again if a wave was running: the one it replaces never finishes.
    _wave.forward(from: 0);
  }

  void _onWaveStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    final done = _image;
    setState(() => _image = null);
    WidgetsBinding.instance.addPostFrameCallback((_) => done?.dispose());
  }

  Future<ui.Image?> _capture() async {
    final boundary = _boundaryKey.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary) return null;
    try {
      return await boundary.toImage(
        pixelRatio: View.of(context).devicePixelRatio,
      );
    } on Object {
      return null;
    }
  }

  @override
  void dispose() {
    _wave.dispose();
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = ThemeWave.isDark(context) ? widget.dark : widget.light;
    final image = _image;

    // The wave is inside the boundary that is captured, so a tap while it is
    // spreading photographs the screen as it looks, wave and all.
    return Theme(
      data: data,
      child: RepaintBoundary(
        key: _boundaryKey,
        child: Stack(
          fit: StackFit.expand,
          children: [
            widget.child,
            if (image != null)
              IgnorePointer(
                child: CustomPaint(
                  painter: _ThemeWavePainter(
                    image: image,
                    origin: _origin,
                    wave: _wave,
                    film: data.colorScheme.primary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Paints the old screen with the wave cut out of it. The wave is two wavy
// circles around the origin, the film's slightly the bigger: outside it the old
// screen, between the two the film, inside the smaller one nothing (the live
// app shows there).
class _ThemeWavePainter extends CustomPainter {
  _ThemeWavePainter({
    required this.image,
    required this.origin,
    required this.wave,
    required this.film,
  }) : super(repaint: wave);

  final ui.Image image;
  final Offset origin;
  final Animation<double> wave;
  final Color film;

  @override
  void paint(Canvas canvas, Size size) {
    final progress = wave.value;
    final seconds =
        progress * ThemeConstants.themeWaveDuration.inMilliseconds / 1000;

    // The radius that covers the screen from the origin, so the edge leaves
    // through the farthest corner.
    final reach =
        [
          Offset.zero,
          Offset(size.width, 0),
          Offset(0, size.height),
          Offset(size.width, size.height),
        ].map((corner) => (corner - origin).distance).reduce(math.max) +
        ThemeConstants.themeWaveEndMargin;
    final radius =
        ThemeConstants.themeWaveStartRadius +
        (reach - ThemeConstants.themeWaveStartRadius) *
            ThemeConstants.themeWaveSpread.transform(progress);

    // The ripples and the film swell then flatten, so the edge is round as a
    // drop, wavy while it spreads and clean again as it leaves.
    final ripple = math.min(
      ThemeConstants.themeWaveRipple *
          _bell(progress, ThemeConstants.themeWaveRippleBell),
      radius * ThemeConstants.themeWaveRippleShare,
    );
    final fine =
        ((radius - ThemeConstants.themeWaveFineFrom) /
                ThemeConstants.themeWaveFineSpan)
            .clamp(0.0, 1.0);
    final filmWidth =
        ThemeConstants.themeWaveFilm *
        _bell(progress, ThemeConstants.themeWaveFilmBell);

    final hole = Path();
    final rim = Path();
    for (var i = 0; i < ThemeConstants.themeWavePoints; i++) {
      final angle = i / ThemeConstants.themeWavePoints * 2 * math.pi;
      final edge = math.max(
        radius + ripple * _ripple(angle, seconds, fine),
        1.0,
      );
      final filmEdge =
          edge +
          filmWidth *
              (ThemeConstants.themeWaveFilmBase +
                  ThemeConstants.themeWaveFilmRipple *
                      math.sin(
                        ThemeConstants.themeWaveFilmLobes * angle -
                            seconds * ThemeConstants.themeWaveFilmSpeed,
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
    canvas.save();
    canvas.clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(screen)
        ..addPath(rim, Offset.zero),
    );
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      screen,
      Paint(),
    );
    canvas.restore();

    canvas.drawPath(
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
    for (final r in ThemeConstants.themeWaveRipples) {
      sum +=
          r.weight *
          (r.fine ? fine : 1) *
          math.sin(r.lobes * angle + seconds * r.speed + r.phase);
    }
    return sum;
  }

  @override
  bool shouldRepaint(_ThemeWavePainter oldDelegate) =>
      image != oldDelegate.image ||
      origin != oldDelegate.origin ||
      film != oldDelegate.film;
}
