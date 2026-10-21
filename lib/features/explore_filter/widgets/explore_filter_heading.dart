// ────────────────────────────────────────────────────────────────
// ExploreFilterHeading
// Figma's "Heading Bottomsheet" of the filter sheet: 16 padding, the info and
// the close button 10 apart. The info is the filter icon in a 48 rounded box
// beside "Filters", centered on that box; the close button sits at the top.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class ExploreFilterHeading extends StatelessWidget {
  const ExploreFilterHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: Row(
              spacing: AppSpacing.s4,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Padding(
                    padding: EdgeInsetsDirectional.all(AppSpacing.s3),
                    child: AppIcon(
                      AppAssets.categoryCoursesFilter,
                      size: AppIconSize.s24,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    AppStrings.exploreFilterTitle.tr,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}
