// ────────────────────────────────────────────────────────────────
// ExploreTopSection
// White header pinned above the scrolling content: status-bar space > app bar
// (the title alone, as Explore is a bottom-bar tab with nothing to go back
// to) > search field with the round filter button.
//
// While searching (`isSearchLayout`) the app bar goes and the search bar takes
// its search layout: a back button, then the active field, then the filter.
// Local state: none (the screen owns the field's controller and focus).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_search_bar.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/screen_size.dart';

class ExploreTopSection extends StatelessWidget {
  const ExploreTopSection({
    required this.title,
    required this.isSearchLayout,
    required this.controller,
    required this.focusNode,
    required this.onBack,
    required this.onFilter,
    super.key,
  });

  final String title;

  /// Whether the search layout shows (no app bar; back button in the bar).
  final bool isSearchLayout;
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onBack;
  final VoidCallback onFilter;

  // Keyed so the search bar (and the field's focus in it) survives the app bar
  // above it coming and going.
  static const ValueKey<String> _searchBarKey = ValueKey('explore-search-bar');

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      AppLayout.statusBarMinHeight,
    );

    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: AppContentWidth(
          child: Column(
            children: [
              if (!isSearchLayout) _AppBar(title: title),
              // Explore's round filter button is 48 (12 around the icon).
              AppSearchBar(
                key: _searchBarKey,
                filterPadding: AppSpacing.s3,
                controller: controller,
                focusNode: focusNode,
                active: isSearchLayout,
                onBack: isSearchLayout ? onBack : null,
                onFilterPressed: onFilter,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// The title alone, at least the 64 of a pushed screen's bar (it grows with
// very large text instead of clipping it).
class _AppBar extends StatelessWidget {
  const _AppBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppLayout.appBarHeight),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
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
