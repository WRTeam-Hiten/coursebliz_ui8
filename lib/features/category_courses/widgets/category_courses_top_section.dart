// ────────────────────────────────────────────────────────────────
// CategoryCoursesTopSection
// White header pinned above the list: the pushed-screen top bar (back button
// and category title, Figma's 72 high) over the search field with the round
// filter button. The screen drives both: the field's text
// (`searchController`) and what the filter button does (`onFilter`).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_search_bar.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';

class CategoryCoursesTopSection extends StatelessWidget {
  const CategoryCoursesTopSection({
    required this.title,
    required this.searchController,
    required this.onFilter,
    super.key,
  });

  /// The listing's title (a category name or a section heading).
  final String title;
  final TextEditingController searchController;
  final VoidCallback onFilter;

  // Figma's app bar above a listing's search field.
  static const double _appBarHeight = 72;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTopBar(title: title, height: _appBarHeight),
          AppContentWidth(
            child: AppSearchBar(
              controller: searchController,
              onFilterPressed: onFilter,
            ),
          ),
        ],
      ),
    );
  }
}
