// ────────────────────────────────────────────────────────────────
// CategoryCoursesIconButton
// Figma's round 40px icon button (8 padding around a 24 icon, or `padding`
// when a screen draws it larger, e.g. Explore's 48px filter): a low-surface
// fill (or `color`, e.g. the white one over Course Details' cover), a
// surface-dim outline and a soft drop shadow. Used for both the back arrow
// and the filter. It squeezes while pressed (SpringPress).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/category_courses_constants.dart';

class CategoryCoursesIconButton extends StatelessWidget {
  const CategoryCoursesIconButton({
    super.key,
    required this.tooltip,
    required this.child,
    this.onPressed,
    this.color,
    this.padding = ThemeConstants.spacing8,
  });

  final String tooltip;
  final Widget child;
  final VoidCallback? onPressed;
  final double padding;

  // null fills with surfaceContainerLow.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: tooltip,
      child: SpringPress.builder(
        pressedScale: ThemeConstants.pressScaleRound,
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
            color: SpringPress.pressedFill(
              color ?? colorScheme.surfaceContainerLow,
              pressAmount,
            ),
            border: Border.all(color: colorScheme.surfaceDim),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(
                  alpha: CategoryCoursesConstants.iconButtonShadowAlpha,
                ),
                offset: const Offset(
                  0,
                  CategoryCoursesConstants.iconButtonShadowOffsetY,
                ),
                blurRadius: CategoryCoursesConstants.iconButtonShadowBlur,
              ),
            ],
          ),
          child: ink,
        ),
      ),
    );
  }
}
