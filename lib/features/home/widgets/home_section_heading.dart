// ────────────────────────────────────────────────────────────────
// HomeSectionHeading
// Figma's "Category Heading": a bold title with an optional "View All" and
// arrow on the right. Shared by Home's sections and the Explore sections.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import 'home_svg_icon.dart';

class HomeSectionHeading extends StatelessWidget {
  const HomeSectionHeading({
    super.key,
    required this.title,
    this.showViewAll = true,
    this.viewAllIcon = AssetsConstants.homeArrowRight,
    this.onViewAll,
  });

  final String title;
  final bool showViewAll;

  // Figma draws the arrow in the brand color on some sections and in plain
  // on-surface on others.
  final String viewAllIcon;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        if (showViewAll)
          GestureDetector(
            onTap: onViewAll,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: ThemeConstants.spacing8,
              children: [
                Text(
                  LabelKeys.homeViewAll.tr,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                HomeSvgIcon(viewAllIcon, size: ThemeConstants.iconSize18),
              ],
            ),
          ),
      ],
    );
  }
}
