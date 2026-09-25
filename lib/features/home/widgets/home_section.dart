// ────────────────────────────────────────────────────────────────
// HomeSection
// Figma's full-width panel every Home section below the header shares:
// background color, 16 padding, a "Category Heading" (title + optional
// "View All") and 14 of space before the content.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import 'home_content_width.dart';
import 'home_svg_icon.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.color,
    required this.title,
    required this.child,
    this.showViewAll = true,
    this.viewAllIcon = AssetsConstants.homeArrowRight,
    this.onViewAll,
  });

  final Color color;
  final String title;
  final Widget child;
  final bool showViewAll;

  // Figma draws the arrow in the brand color on some sections and in plain
  // on-surface on others.
  final String viewAllIcon;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: HomeContentWidth(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing14,
            children: [
              _SectionHeading(
                title: title,
                showViewAll: showViewAll,
                viewAllIcon: viewAllIcon,
                onViewAll: onViewAll,
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.showViewAll,
    required this.viewAllIcon,
    required this.onViewAll,
  });

  final String title;
  final bool showViewAll;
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
