// ────────────────────────────────────────────────────────────────
// AppSectionHeader
// Figma's "Category Heading": a bold title with an optional "View All" and
// arrow on the right. Shared by Home's sections and the Explore sections.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// A section title with an optional "View All" action.
class AppSectionHeader extends StatelessWidget {
  /// Shows [title] and, when [showViewAll], the View All action.
  const AppSectionHeader({
    required this.title,
    super.key,
    this.showViewAll = true,
    this.viewAllIcon = AppAssets.homeArrowRight,
    this.onViewAll,
  });

  /// The section title (already translated).
  final String title;

  /// Whether the View All action is shown.
  final bool showViewAll;

  /// Figma draws the arrow in the brand color on some sections and in plain
  /// on-surface on others.
  final String viewAllIcon;

  /// Called by View All.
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
          AppTapTarget(
            child: Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onViewAll,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.s2,
                  children: [
                    Text(
                      AppStrings.homeViewAll.tr,
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    AppIcon(viewAllIcon, size: AppIconSize.s18),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
