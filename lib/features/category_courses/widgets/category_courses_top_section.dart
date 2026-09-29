// ────────────────────────────────────────────────────────────────
// CategoryCoursesTopSection
// White header pinned above the list: status-bar space > app bar (back
// button + category title) > search field with the round filter button.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/category_courses_constants.dart';
import 'category_courses_back_arrow.dart';
import 'category_courses_icon_button.dart';

class CategoryCoursesTopSection extends StatelessWidget {
  const CategoryCoursesTopSection({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final topPadding = math.max(
      CategoryCoursesConstants.statusBarMinHeight,
      MediaQuery.paddingOf(context).top,
    );

    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          child: Column(
            children: [
              _AppBar(title: title),
              const _SearchBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: CategoryCoursesConstants.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
        ),
        child: Row(
          spacing: ThemeConstants.spacing16,
          children: [
            CategoryCoursesIconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: Get.back,
              child: const CategoryCoursesBackArrow(),
            ),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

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
