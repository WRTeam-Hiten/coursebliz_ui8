// ────────────────────────────────────────────────────────────────
// PressArea
// Makes a row or tile tappable without changing how it looks: the area
// squeezes a little while held (SpringPress) and ripples inside `radius`. The
// ripple sits on a Material of its own, so it paints above any fill the child
// is drawn on. Shared by the list rows and tiles that open or toggle something.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';
import 'spring_press.dart';

class PressArea extends StatelessWidget {
  const PressArea({
    super.key,
    required this.onTap,
    required this.child,
    this.radius = ThemeConstants.radius12,
  });

  final VoidCallback onTap;
  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return SpringPress(
      pressedScale: ThemeConstants.pressScaleWide,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: child,
        ),
      ),
    );
  }
}
