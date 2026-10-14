// ────────────────────────────────────────────────────────────────
// CategoryCoursesTopSection
// White header pinned above the list: status-bar space > app bar (back
// button + category title) > search field with the round filter button, which
// opens the Explore filter sheet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../core/constants/theme_constants.dart';
import '../../explore_filter/widgets/explore_filter_sheet.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/category_courses_constants.dart';
import 'category_courses_back_arrow.dart';
import 'category_courses_icon_button.dart';
import 'category_courses_search_bar.dart';

class CategoryCoursesTopSection extends StatelessWidget {
  const CategoryCoursesTopSection({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      CategoryCoursesConstants.statusBarMinHeight,
    );

    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          child: Column(
            children: [
              _AppBar(title: title),
              const CategoryCoursesSearchBar(
                onFilterPressed: ExploreFilterSheet.show,
              ),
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
