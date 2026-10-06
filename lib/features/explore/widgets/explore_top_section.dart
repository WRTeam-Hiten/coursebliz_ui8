// ────────────────────────────────────────────────────────────────
// ExploreTopSection
// White header pinned above the scrolling content: status-bar space > app bar
// (the title alone, as Explore is a bottom-bar tab with nothing to go back
// to) > search field with the round filter button.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../category_courses/constants/category_courses_constants.dart';
import '../../category_courses/widgets/category_courses_search_bar.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/explore_constants.dart';

class ExploreTopSection extends StatelessWidget {
  const ExploreTopSection({super.key, required this.title});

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
              // Explore's round filter button is 48 (12 around the icon).
              const CategoryCoursesSearchBar(
                filterPadding: ThemeConstants.spacing12,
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
      height: ExploreConstants.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
        ),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
