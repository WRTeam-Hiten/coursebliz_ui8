// ────────────────────────────────────────────────────────────────
// HomeCard
// Figma's white rounded card (radius 16) used by the featured, running,
// course and instructor cards; `borderColor` adds the 1px outline the
// instructor cards draw where they sit on a white section.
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
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
        border: borderColor == null ? null : Border.all(color: borderColor),
        boxShadow: boxShadow,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
