// ────────────────────────────────────────────────────────────────
// HomeCard
// Figma's white rounded card (radius 16, or 24 on the instructor listing's
// full cards via `radius`) used by the featured, running, course and
// instructor cards; `borderColor` adds the 1px outline the instructor cards
// draw where they sit on a white section, and `onTap` makes the whole card
// a button with a ripple (a button inside it still takes its own taps).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
    this.boxShadow,
    this.borderColor,
    this.radius = ThemeConstants.radius16,
    this.onTap,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;
    final onTap = this.onTap;
    final content = Padding(padding: padding, child: child);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(radius),
        border: borderColor == null ? null : Border.all(color: borderColor),
        boxShadow: boxShadow,
      ),
      child: onTap == null
          ? content
          : Material(
              type: MaterialType.transparency,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}
