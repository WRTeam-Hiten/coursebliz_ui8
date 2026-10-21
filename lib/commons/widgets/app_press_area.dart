// ────────────────────────────────────────────────────────────────
// AppPressArea
// Makes a row or tile tappable without changing how it looks: the area
// squeezes a little while held (AppSpringPress) and ripples inside `radius`. The
// ripple sits on a Material of its own, so it paints above any fill the child
// is drawn on. Shared by the list rows and tiles that open or toggle something.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// Makes any content tappable with an ink ripple and the wide press squeeze.
class AppPressArea extends StatelessWidget {
  /// Calls [onTap] when [child] is tapped.
  const AppPressArea({
    required this.onTap,
    required this.child,
    super.key,
    this.radius = AppRadius.md,
  });

  /// Called when tapped.
  final VoidCallback onTap;

  /// The content.
  final Widget child;

  /// The corner radius of the ripple.
  final double radius;

  @override
  Widget build(BuildContext context) {
    return AppSpringPress(
      pressedScale: AppMotion.pressScaleWide,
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
