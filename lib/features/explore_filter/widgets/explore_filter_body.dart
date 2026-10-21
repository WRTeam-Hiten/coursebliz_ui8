// ────────────────────────────────────────────────────────────────
// ExploreFilterBody
// Figma's "Container" of the filter sheet: the tab rail beside the open tab's
// "Tab View" (the category cards, or the option rows), which scrolls when a
// short screen leaves it too little room. Switching tabs cross-fades the
// options.
// Local state: none (the sheet keeps the open tab and the picks).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_options.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_tab.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_category_grid.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_option_list.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_tab_rail.dart';

class ExploreFilterBody extends StatelessWidget {
  const ExploreFilterBody({
    required this.options,
    required this.tab,
    required this.indicated,
    required this.picked,
    required this.onTabSelected,
    required this.onTapped,
    super.key,
  });

  /// What each tab offers.
  final ExploreFilterOptions options;

  /// The open tab.
  final ExploreFilterTab tab;

  /// The tabs whose rail entry shows the "picked" dot.
  final Set<ExploreFilterTab> indicated;

  /// The positions picked in the open tab.
  final Set<int> picked;

  final ValueChanged<ExploreFilterTab> onTabSelected;

  /// Told the position of the tapped option of the open tab.
  final ValueChanged<int> onTapped;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExploreFilterTabRail(
          selected: tab,
          indicated: indicated,
          onSelected: onTabSelected,
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: AppDurations.selection,
            layoutBuilder: _fillLayout,
            child: SingleChildScrollView(
              key: ValueKey(tab),
              child: _Pane(
                options: options,
                tab: tab,
                picked: picked,
                onTapped: onTapped,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Each pane fills the area beside the rail (the default layout would center
  // it), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(children: [...previous, ?current]);
  }
}

// Figma's "Tab View" for the open tab.
class _Pane extends StatelessWidget {
  const _Pane({
    required this.options,
    required this.tab,
    required this.picked,
    required this.onTapped,
  });

  final ExploreFilterOptions options;
  final ExploreFilterTab tab;
  final Set<int> picked;
  final ValueChanged<int> onTapped;

  @override
  Widget build(BuildContext context) {
    return switch (tab) {
      ExploreFilterTab.categories => Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: ExploreFilterCategoryGrid(
          categories: options.categories,
          selected: picked,
          onTapped: onTapped,
        ),
      ),
      _ => ExploreFilterOptionList(
        options: options.optionLabels(tab),
        selected: picked,
        isMultiSelect: tab.isMultiSelect,
        onTapped: onTapped,
      ),
    };
  }
}
