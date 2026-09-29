// ────────────────────────────────────────────────────────────────
// AllCategoriesItem
// Figma's "Category Item": a white 14-radius card, 16 padding, a 24 icon and
// the name over its brand-colored course count, 14 apart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/all_category.dart';

class AllCategoriesItem extends StatelessWidget {
  const AllCategoriesItem({super.key, required this.category});

  final AllCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final route = category.route;

    // An item with no screen yet has no onTap, so it shows no ripple either.
    return Material(
      color: colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: route == null ? null : () => Get.toNamed(route),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
          child: Row(
            spacing: ThemeConstants.spacing14,
            children: [
              HomeSvgIcon(category.iconAsset, size: ThemeConstants.iconSize24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: ThemeConstants.spacing4,
                  children: [
                    Text(
                      category.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      LabelKeys.allCategoriesCourseCount.trParams({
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
