// ────────────────────────────────────────────────────────────────
// ProfileThemeSwitch
// Figma's "Toggle" at the end of the Dark Mode row: on (brand track, light
// thumb at the end) while the app is dark, off (grey track, white thumb at the
// start) while it is light. It shows the theme the app is using, so it starts
// on when the phone itself is dark.
//
// Figma draws the two states as two separate exports; this draws both ends of
// one toggle so a change moves the thumb across while the track and thumb
// change color, instead of cross-fading two pictures. The thumb travels on a
// spring that carries it a hair past the end before it settles, the colors
// follow on a calmer one, and while the row is held (`pressed`) the thumb
// stretches wider under the finger and shrinks back on letting go.
//
// The switch only displays the state; the Dark Mode row takes the tap (see
// `toggle`), which flips the whole app between the light and dark themes:
// Get.changeThemeMode swaps GetMaterialApp's ThemeMode, and every screen
// rebuilds with the other scheme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/spring_animation.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/spring_constants.dart';
import '../constants/profile_constants.dart';

class ProfileThemeSwitch extends StatefulWidget {
  const ProfileThemeSwitch({
    super.key,
    required this.dark,
    this.pressed = false,
  });

  final bool dark;

  // Whether a finger is down on the row that holds the switch.
  final bool pressed;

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
  State<ProfileThemeSwitch> createState() => _ProfileThemeSwitchState();
}

class _ProfileThemeSwitchState extends State<ProfileThemeSwitch>
    with TickerProviderStateMixin {
  // 0 is Figma's off toggle, 1 its on toggle. Unbounded: the spring carries the
  // thumb a little past either end before it settles.
  late final AnimationController _position = AnimationController.unbounded(
    vsync: this,
    value: _target,
  );

  // How far the colors have changed, 0 to 1.
  late final AnimationController _color = AnimationController.unbounded(
    vsync: this,
    value: _target,
  );

  // The thumb's width as a share of its resting width, up to the stretch while
  // the row is held.
  late final AnimationController _stretch = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  double get _target => widget.dark ? 1 : 0;

  @override
  void didUpdateWidget(ProfileThemeSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A phone set to reduce motion changes the switch without the travel.
    final still = MediaQuery.disableAnimationsOf(context);

    if (widget.dark != oldWidget.dark) {
      if (still) {
        _position.value = _target;
        _color.value = _target;
      } else {
        _position.springTo(_target, SpringConstants.spatialFast);
        _color.springTo(_target, SpringConstants.effectsDefault);
      }
    }
    if (widget.pressed != oldWidget.pressed && !still) {
      _stretch.springTo(
        widget.pressed ? ProfileConstants.toggleThumbStretch : 1,
        SpringConstants.spatialFast,
      );
    }
  }

  @override
  void dispose() {
    _position.dispose();
    _color.dispose();
    _stretch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textDirection = Directionality.of(context);

    return AnimatedBuilder(
      animation: Listenable.merge([_position, _color, _stretch]),
      builder: (context, _) {
        final colorProgress = _color.value.clamp(0.0, 1.0);

        return CustomPaint(
          size: const Size(
            ProfileConstants.toggleWidth,
            ProfileConstants.toggleHeight,
          ),
          painter: _ToggleCanvas(
            position: _position.value,
            stretch: _stretch.value,
            textDirection: textDirection,
            // Figma's grey and brand tracks, and its light thumb on the brand
            // one, are the roles the exported icons map to; the off thumb is
            // white.
            trackColor: Color.lerp(
              colorScheme.outlineVariant,
              colorScheme.primary,
              colorProgress,
            )!,
            thumbColor: Color.lerp(
              AppColors.neutral100,
              colorScheme.onPrimary,
              colorProgress,
            )!,
          ),
        );
      },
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

// [position] 0 is Figma's off toggle, 1 its on toggle: the thumb travels from
// the start edge to the end edge, a little past either while it springs.
// [stretch] widens the thumb to that many times its width, its far edge
// staying inside the track.
class _ToggleCanvas extends CustomPainter {
  const _ToggleCanvas({
    required this.position,
    required this.stretch,
    required this.textDirection,
    required this.trackColor,
    required this.thumbColor,
  });

  final double position;
  final double stretch;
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

    // The thumb is inset the same on every side at rest, so it starts that far
    // in and travels the width less its own and the insets on both sides.
    const inset = ProfileConstants.toggleThumbInset;
    final thumbHeight = size.height - 2 * inset;
    final thumbWidth = thumbHeight * stretch;
    final startX = inset + (size.width - 2 * inset - thumbWidth) * position;
    final left = textDirection == TextDirection.rtl
        ? size.width - startX - thumbWidth
        : startX;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left, inset, thumbWidth, thumbHeight),
        Radius.circular(thumbHeight / 2),
      ),
      Paint()..color = thumbColor,
    );
  }

  @override
  bool shouldRepaint(_ToggleCanvas old) =>
      old.position != position ||
      old.stretch != stretch ||
      old.textDirection != textDirection ||
      old.trackColor != trackColor ||
      old.thumbColor != thumbColor;
}
