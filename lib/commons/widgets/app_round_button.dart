// ────────────────────────────────────────────────────────────────
// AppRoundButton
// A round icon button: a circle of `color` (optionally with a 1px outline and
// a shadow) around `child`, which squeezes while held (AppSpringPress) and
// ripples inside the circle. The ink sits inside the fill, so a tappable
// button keeps the exact geometry of a static one. Taps count across at
// least 44 × 44 (AppTapTarget) while the circle keeps its drawn size.
// Shared by the round like / share / play / send / edit buttons.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_motion.dart';

/// A filled circular icon button with press feedback.
class AppRoundButton extends StatelessWidget {
  /// A circle of [color] with [padding] around [child], labelled
  /// [semanticLabel] for screen readers.
  const AppRoundButton({
    required this.color,
    required this.padding,
    required this.child,
    required this.onTap,
    required this.semanticLabel,
    super.key,
    this.borderColor,
    this.boxShadow,
  });

  /// The circle's fill.
  final Color color;

  /// The space between the circle's edge and [child] on every side.
  final double padding;

  /// The icon.
  final Widget child;

  /// Called when the button is tapped.
  final VoidCallback onTap;

  /// What the button does, read by screen readers (already translated).
  final String semanticLabel;

  /// A 1px outline drawn inside the circle; null draws none.
  final Color? borderColor;

  /// The circle's shadow; null casts none.
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: AppTapTarget(
        child: AppSpringPress.builder(
          pressedScale: AppMotion.pressScaleRound,
          child: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: EdgeInsetsDirectional.all(padding),
                child: child,
              ),
            ),
          ),
          builder: (context, pressAmount, ink) => DecoratedBox(
            decoration: BoxDecoration(
              color: AppSpringPress.pressedFill(color, pressAmount),
              shape: BoxShape.circle,
              border: borderColor == null
                  ? null
                  : Border.all(color: borderColor),
              boxShadow: boxShadow,
            ),
            child: ink,
          ),
        ),
      ),
    );
  }
}
