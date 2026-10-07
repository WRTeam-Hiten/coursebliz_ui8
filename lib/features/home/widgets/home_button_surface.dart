// ────────────────────────────────────────────────────────────────
// HomeButtonSurface
// Figma's 8-radius button shell: a filled surface (optionally with a 1px inside
// outline) that ripples when `onTap` is given, and a tappable one squeezes and
// rounds its corners while held (SpringPress). Shared by the course cards' like
// and Enroll Now buttons and My Learning's card buttons.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/theme_constants.dart';

class HomeButtonSurface extends StatelessWidget {
  const HomeButtonSurface({
    super.key,
    required this.color,
    required this.padding,
    required this.child,
    this.borderColor,
    this.onTap,
  });

  final Color color;
  final EdgeInsetsGeometry padding;
  final Widget child;

  // The outline some buttons draw inside their edge (Figma's "Edit Review").
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return SpringPress.builder(
      enabled: onTap != null,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
      builder: (context, pressAmount, inkWell) => Material(
        color: SpringPress.pressedFill(color, pressAmount),
        // The corners and the fill follow the press every frame, so the
        // Material must not ease them on its own as well.
        animationDuration: Duration.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            // Only the squeeze rounds the corners; the rebound past the
            // button's size keeps them at their resting radius.
            lerpDouble(
              ThemeConstants.radius8,
              ThemeConstants.pressRadius,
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
