// ────────────────────────────────────────────────────────────────
// ExploreTopSection
// White header pinned above the scrolling content: status-bar space > app bar
// (the title alone, as Explore is a bottom-bar tab with nothing to go back
// to) > search field with the round filter button.
//
// While searching (`searchLayout`) the app bar goes and the search bar takes
// its search layout: a back button, then the active field, then the filter.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../core/constants/theme_constants.dart';
import '../../category_courses/constants/category_courses_constants.dart';
import '../../category_courses/widgets/category_courses_search_bar.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/explore_constants.dart';

class ExploreTopSection extends StatelessWidget {
  const ExploreTopSection({
    super.key,
    required this.title,
    required this.searchLayout,
    required this.controller,
    required this.focusNode,
    required this.onBack,
    required this.onFilter,
  });

  final String title;
  final bool searchLayout;
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onBack;
  final VoidCallback onFilter;

  // Keyed so the search bar (and the field's focus in it) survives the app bar
  // above it coming and going.
  static const _searchBarKey = ValueKey('explore-search-bar');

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
              if (!searchLayout) _AppBar(title: title),
              // Explore's round filter button is 48 (12 around the icon).
              CategoryCoursesSearchBar(
                key: _searchBarKey,
                filterPadding: ThemeConstants.spacing12,
                controller: controller,
                focusNode: focusNode,
                active: searchLayout,
                onBack: searchLayout ? onBack : null,
                onFilterPressed: onFilter,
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
