// ────────────────────────────────────────────────────────────────
// AppThemeWave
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
// The wave itself is drawn by AppThemeWavePainter (app_theme_wave_painter.dart).
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foxora/commons/widgets/app_theme_wave_painter.dart';
import 'package:foxora/core/theme/app_theme_controller.dart';

/// Pours the new theme out of the Dark Mode switch when the theme changes.
class AppThemeWave extends StatefulWidget {
  /// Wraps the app; [light] and [dark] are its two themes.
  const AppThemeWave({
    required this.light,
    required this.dark,
    required this.child,
    super.key,
  });

  /// The light theme.
  final ThemeData light;

  /// The dark theme.
  final ThemeData dark;

  /// The app.
  final Widget child;

  // Whether the app is on, or is switching to, its dark theme (whatever chose
  // it: the phone's setting or the Dark Mode switch). Reads the app's theme
  // mode, not Theme.brightness, which only flips halfway through a fade.
  static bool isDark(BuildContext context) {
    return switch (AppThemeController.mode.value) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system =>
        MediaQuery.platformBrightnessOf(context) == Brightness.dark,
    };
  }

  // Switches the app to the other theme, the new one spreading from [origin]
  // (a point in global coordinates, the center of the switch that was tapped).
  // Without an origin, or without a AppThemeWave above [context], it just
  // switches.
  static void toggle(BuildContext context, {Offset? origin}) {
    final wave = context.findAncestorStateOfType<_ThemeWaveState>();
    if (wave == null || origin == null) {
      unawaited(
        AppThemeController.change(
          isDark(context) ? ThemeMode.light : ThemeMode.dark,
        ),
      );
      return;
    }
    wave._toggle(origin);
  }

  @override
  State<AppThemeWave> createState() => _ThemeWaveState();
}

class _ThemeWaveState extends State<AppThemeWave>
    with SingleTickerProviderStateMixin {
  final GlobalKey _boundaryKey = GlobalKey();

  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: AppThemeWavePainter.duration,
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

    final next = AppThemeWave.isDark(context)
        ? ThemeMode.light
        : ThemeMode.dark;
    if (MediaQuery.disableAnimationsOf(context)) {
      unawaited(AppThemeController.change(next));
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
      unawaited(AppThemeController.change(next));
      return;
    }

    final replaced = _image;
    setState(() {
      _image = image;
      _origin = box.globalToLocal(globalOrigin);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => replaced?.dispose());
    unawaited(AppThemeController.change(next));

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
    final data = AppThemeWave.isDark(context) ? widget.dark : widget.light;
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
                  painter: AppThemeWavePainter(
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
