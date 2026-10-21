// ────────────────────────────────────────────────────────────────
// AllCategoriesItem
// Figma's "Category Item": a white 14-radius card, 16 padding, a 24 icon and
// the name over its brand-colored course count, 14 apart. Tapping it opens
// that category's course listing.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/all_categories/models/all_category.dart';
import 'package:get/get.dart';

class AllCategoriesItem extends StatelessWidget {
  const AllCategoriesItem({required this.category, super.key});

  final AllCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(AppRadius.mdPlus),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => AppNavigator.openCategory(category.id),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
          child: Row(
            spacing: AppSpacing.s3Half,
            children: [
              AppIcon(category.iconAsset, size: AppIconSize.s24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s1,
                  children: [
                    Text(
                      category.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      AppStrings.allCategoriesCourseCount.trParams({
                        'count': '${category.courseCount}',
                      }),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
