// ────────────────────────────────────────────────────────────────
// ProfileThemeSwitch
// Figma's "Toggle" at the end of the Dark Mode row: on (brand track, solid
// light thumb at the end) while the app is dark, off (grey track, hollow ring
// thumb at the start) while it is light. It shows the theme the app is using,
// so it starts on when the phone itself is dark.
//
// Figma draws the two states as two separate exports; this draws both ends of
// one toggle so a change slides the thumb across while the track changes color
// and the ring fills in, instead of cross-fading two pictures.
//
// The switch only displays the state; the Dark Mode row takes the tap (see
// `toggle`), which flips the whole app between the light and dark themes:
// Get.changeThemeMode swaps GetMaterialApp's ThemeMode, and every screen
// rebuilds with the other scheme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/profile_constants.dart';

class ProfileThemeSwitch extends StatelessWidget {
  const ProfileThemeSwitch({super.key, required this.dark});

  final bool dark;

  // Whether the app is on, or is switching to, its dark theme (whatever chose
  // it: the phone's setting or this switch). Reads the mode GetX was given, not
  // Theme.brightness, which only flips halfway through the theme's 200ms fade
  // and would leave the thumb waiting for it.
  static bool isDark(BuildContext context) {
    return switch (Get.rootController.themeMode ?? ThemeMode.system) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system =>
        MediaQuery.platformBrightnessOf(context) == Brightness.dark,
    };
  }

  // Switches the whole app to the other theme.
  static void toggle(BuildContext context) =>
      Get.changeThemeMode(isDark(context) ? ThemeMode.light : ThemeMode.dark);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textDirection = Directionality.of(context);

    // The first build sits at its end without animating; later ones slide.
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: dark ? 1 : 0),
      duration: ThemeConstants.selectionDuration,
      curve: ThemeConstants.selectionCurve,
      builder: (context, progress, _) => CustomPaint(
        size: const Size(
          ProfileConstants.toggleWidth,
          ProfileConstants.toggleHeight,
        ),
        painter: _ToggleCanvas(
          progress: progress,
          textDirection: textDirection,
          // Figma's grey and brand tracks, and its light thumb on the brand
          // one, are the roles the exported icons map to; the ring is white.
          trackColor: Color.lerp(
            colorScheme.outlineVariant,
            colorScheme.primary,
            progress,
          )!,
          thumbColor: Color.lerp(
            AppColors.neutral100,
            colorScheme.onPrimary,
            progress,
          )!,
        ),
      ),
    );
  }
}

// Rebuilds [builder] whenever the app's theme mode changes, so everything that
// shows it (the switch, the row's toggled state) moves on the tap.
class ThemeModeBuilder extends StatelessWidget {
  const ThemeModeBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, bool dark) builder;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GetMaterialController>(
      builder: (_) => builder(context, ProfileThemeSwitch.isDark(context)),
    );
  }
}

// [progress] 0 is Figma's off toggle, 1 its on toggle: the thumb travels from
// the start edge to the end edge while its ring fills in.
class _ToggleCanvas extends CustomPainter {
  const _ToggleCanvas({
    required this.progress,
    required this.textDirection,
    required this.trackColor,
    required this.thumbColor,
  });

  final double progress;
  final TextDirection textDirection;
  final Color trackColor;
  final Color thumbColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        Radius.circular(size.height / 2),
      ),
      Paint()..color = trackColor,
    );

    // The thumb is a circle inset the same on every side, so its centre starts
    // half the height in and travels the width less the height.
    final thumbRadius = size.height / 2 - ProfileConstants.toggleThumbInset;
    final travel = (size.width - size.height) * progress;
    final centerX = size.height / 2 + travel;
    final center = Offset(
      textDirection == TextDirection.rtl ? size.width - centerX : centerX,
      size.height / 2,
    );

    final thumb = Path()
      ..fillType = PathFillType.evenOdd
      ..addOval(Rect.fromCircle(center: center, radius: thumbRadius));
    final ringHole =
        (thumbRadius - ProfileConstants.toggleRingWidth) * (1 - progress);
    if (ringHole > 0) {
      thumb.addOval(Rect.fromCircle(center: center, radius: ringHole));
    }
    canvas.drawPath(thumb, Paint()..color = thumbColor);
  }

  @override
  bool shouldRepaint(_ToggleCanvas old) =>
      old.progress != progress ||
      old.textDirection != textDirection ||
      old.trackColor != trackColor ||
      old.thumbColor != thumbColor;
}
