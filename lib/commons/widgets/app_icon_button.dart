// ────────────────────────────────────────────────────────────────
// AppIconButton
// Figma's round 40px icon button (8 padding around a 24 icon, or `padding`
// when a screen draws it larger, e.g. Explore's 48px filter): a low-surface
// fill (or `color`, e.g. the white one over Course Details' cover), a
// surface-dim outline and a soft drop shadow. Used for both the back arrow
// and the filter. It squeezes while pressed (AppSpringPress).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// Figma's round 40 icon button with an outline and soft shadow.
class AppIconButton extends StatelessWidget {
  /// An icon button labelled [tooltip].
  const AppIconButton({
    required this.tooltip,
    required this.child,
    super.key,
    this.onPressed,
    this.color,
    this.padding = AppSpacing.s2,
  });

  /// What the button does, shown on long press and read by screen readers (already translated).
  final String tooltip;

  /// The icon.
  final Widget child;

  /// Called when tapped; null disables the button.
  final VoidCallback? onPressed;

  /// The space around [child].
  final double padding;

  /// null fills with surfaceContainerLow.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: tooltip,
      // 40 drawn; taps count across 44.
      child: AppTapTarget(
        child: AppSpringPress.builder(
          pressedScale: AppMotion.pressScaleRound,
          enabled: onPressed != null,
          child: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: Padding(
                padding: EdgeInsetsDirectional.all(padding),
                child: child,
              ),
            ),
          ),
          builder: (context, pressAmount, ink) => DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppSpringPress.pressedFill(
                color ?? colorScheme.surfaceContainerLow,
                pressAmount,
              ),
              border: Border.all(color: colorScheme.surfaceDim),
              boxShadow: AppShadows.soft(colorScheme),
            ),
            child: ink,
          ),
        ),
      ),
    );
  }
}
