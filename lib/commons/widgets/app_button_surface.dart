// ────────────────────────────────────────────────────────────────
// AppButtonSurface
// Figma's 8-radius button shell: a filled surface (optionally with a 1px inside
// outline) that ripples when `onTap` is given, and a tappable one squeezes and
// rounds its corners while held (AppSpringPress). Shared by the course cards' like
// and Enroll Now buttons and My Learning's card buttons.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';

import 'package:foxora/core/theme/app_spacing.dart';

/// Figma's 8-radius button shell with press feedback.
class AppButtonSurface extends StatelessWidget {
  /// A [color] surface with [padding] around [child]; tappable when [onTap] is set.
  const AppButtonSurface({
    required this.color,
    required this.padding,
    required this.child,
    super.key,
    this.borderColor,
    this.onTap,
  });

  static const double _pressRadius = 18;

  /// The fill.
  final Color color;

  /// The space around [child].
  final EdgeInsetsGeometry padding;

  /// The content.
  final Widget child;

  /// The outline some buttons draw inside their edge (Figma's "Edit Review").
  final Color? borderColor;

  /// Called when tapped; null draws a static surface.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return AppSpringPress.builder(
      enabled: onTap != null,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
      builder: (context, pressAmount, inkWell) => Material(
        color: AppSpringPress.pressedFill(color, pressAmount),
        // The corners and the fill follow the press every frame, so the
        // Material must not ease them on its own as well.
        animationDuration: Duration.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            // Only the squeeze rounds the corners; the rebound past the
            // button's size keeps them at their resting radius.
            lerpDouble(
              AppRadius.sm,
              AppButtonSurface._pressRadius,
              pressAmount.clamp(0.0, 1.0),
            )!,
          ),
          side: borderColor == null
              ? BorderSide.none
              : BorderSide(color: borderColor),
        ),
        clipBehavior: Clip.antiAlias,
        child: inkWell,
      ),
    );
  }
}
