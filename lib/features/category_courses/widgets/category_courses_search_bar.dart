// ────────────────────────────────────────────────────────────────
// CategoryCoursesSearchBar
// Figma's "Searchbar": a search field with the round filter button beside
// it, 16 padding at the sides and below. Shared by the category course
// listing and the Explore screen, whose round filter button is padded more
// (`filterPadding`).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_svg_icon.dart';
import 'category_courses_icon_button.dart';

class CategoryCoursesSearchBar extends StatelessWidget {
  const CategoryCoursesSearchBar({
    super.key,
    this.filterPadding = ThemeConstants.spacing8,
  });

  final double filterPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: ThemeConstants.spacing16,
        end: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing12,
        children: [
          const Expanded(child: _SearchField()),
          CategoryCoursesIconButton(
            tooltip: LabelKeys.categoryCoursesFilter.tr,
            padding: filterPadding,
            child: const HomeSvgIcon(
              AssetsConstants.categoryCoursesFilter,
              size: ThemeConstants.iconSize24,
            ),
          ),
        ],
      ),
    );
  }
}

// Height comes from the 24 icon + 12 padding on each side (Figma's 48); the
// 1px outline is drawn inside that box, as Figma's stroke is.
class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius12),
        border: Border.all(color: context.appColorExtension.outlineDim),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing14,
          vertical: ThemeConstants.spacing12,
        ),
        child: Row(
          spacing: ThemeConstants.spacing12,
          children: [
            const HomeSvgIcon(
              AssetsConstants.categoryCoursesSearch,
              size: ThemeConstants.iconSize24,
            ),
            Expanded(
              child: TextField(
                textInputAction: TextInputAction.search,
                style: labelStyle?.copyWith(color: colorScheme.onSurface),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: LabelKeys.categoryCoursesSearchHint.tr,
                  hintStyle: labelStyle?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
