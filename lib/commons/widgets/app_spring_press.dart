// ────────────────────────────────────────────────────────────────
// AppSpringPress
// Press feedback for a button: while a finger is down the button squeezes a
// little, and on letting go it springs back past its size and settles. It
// listens to the raw pointer, so the squeeze starts at once, even on a quick
// tap, and it leaves the button's own tap and ripple alone. A finger that
// drags away (a scroll) lets the button go.
//
// `AppSpringPress.builder` also hands the press to the button as an amount (0 at
// rest, 1 fully pressed, a little below 0 on the rebound), for a button whose
// corners round while it is held, and whose fill takes the pressed layer
// (`AppSpringPress.pressedFill`), so a button that almost matches its background
// (in the dark theme) still shows its shape when it is pressed.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' show Brightness, Colors, ThemeData;
import 'package:flutter/widgets.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/utils/spring_animation.dart';

/// Squeezes its child while pressed and springs it back with a rebound.
class AppSpringPress extends StatefulWidget {
  /// Squeezes [child] while it is pressed.
  const AppSpringPress({
    required Widget this.child,
    super.key,
    this.pressedScale = AppMotion.pressScale,
    this.enabled = true,
  }) : builder = _childOnly;

  /// Squeezes the widget [builder] makes, handing it the press amount for fills that follow the press.
  const AppSpringPress.builder({
    required this.builder,
    super.key,
    this.child,
    this.pressedScale = AppMotion.pressScale,
    this.enabled = true,
  });

  static const double _layerAlpha = 0.16;
  static const double _reboundSpeed = 5;

  /// Builds the pressed widget from the press amount (0 at rest, 1 fully pressed) and [child].
  final ValueWidgetBuilder<double> builder;

  /// The content (typically the ink layer).
  final Widget? child;

  /// How small the button gets while held, as a share of its size.
  final double pressedScale;

  /// False leaves the button still: one that does nothing when tapped.
  final bool enabled;

  // [fill] as it looks while the button is held: the fill with a lighter layer
  // on a dark one and a darker layer on a light one, [amount] of the way (the
  // press amount `AppSpringPress.builder` gives). Paint it as the button's fill.
  static Color pressedFill(Color fill, double amount) {
    final layer = ThemeData.estimateBrightnessForColor(fill) == Brightness.dark
        ? Colors
              .white // pressed-state overlay, lightens a dark fill whatever the theme
        : Colors
              .black; // pressed-state overlay, darkens a light fill whatever the theme

    return Color.lerp(
      fill,
      Color.alphaBlend(
        layer.withValues(alpha: AppSpringPress._layerAlpha),
        fill,
      ),
      amount.clamp(0.0, 1.0),
    )!;
  }

  static Widget _childOnly(
    BuildContext context,
    double amount,
    Widget? child,
  ) => child!;

  @override
  State<AppSpringPress> createState() => _SpringPressState();
}

class _SpringPressState extends State<AppSpringPress>
    with SingleTickerProviderStateMixin {
  // 0 at rest, 1 fully pressed. Unbounded: the rebound goes a little below 0.
  late final AnimationController _press = AnimationController.unbounded(
    vsync: this,
  );

  // Where the finger went down; null while no finger is down.
  Offset? _downAt;

  void _onDown(PointerDownEvent event) {
    // A phone set to reduce motion keeps its buttons still.
    if (!widget.enabled || MediaQuery.disableAnimationsOf(context)) return;
    _downAt = event.position;
    unawaited(_press.springTo(1, SpringConstants.spatialFast));
  }

  void _onMove(PointerMoveEvent event) {
    final downAt = _downAt;
    if (downAt != null && (event.position - downAt).distance > kTouchSlop) {
      _release();
    }
  }

  void _release() {
    if (_downAt == null) return;
    _downAt = null;
    // The rebound speed is in scale per second, and the press runs the other
    // way. A shallow press (a full-width pill) rebounds in proportion, so it
    // does not outgrow its own squeeze.
    final depth = 1 - widget.pressedScale;
    final reboundSpeed =
        AppSpringPress._reboundSpeed *
        math.min(1.0, depth / (1 - AppMotion.pressScale));
    unawaited(
      _press.springTo(
        0,
        SpringConstants.spatialFast,
        velocity: _press.velocity - reboundSpeed / depth,
      ),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: _onDown,
      onPointerMove: _onMove,
      onPointerUp: (_) => _release(),
      onPointerCancel: (_) => _release(),
      child: AnimatedBuilder(
        animation: _press,
        child: widget.child,
        builder: (context, child) {
          final amount = _press.value;

          return Transform.scale(
            scale: 1 - (1 - widget.pressedScale) * amount,
            child: widget.builder(context, amount, child),
          );
        },
      ),
    );
  }
}
