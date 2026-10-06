// ────────────────────────────────────────────────────────────────
// ExploreFilterSheet
// Figma's "Chapter Details" bottom sheet, opened by the Explore search bar's
// filter button: a heading (the filter icon, "Filters" and a close button),
// the tab rail beside the open tab's options, and the Clear / Apply pair on
// its own bar at the foot.
//
// Opens on the Categories tab (the category cards in two columns, several
// pickable at once). Price, Learning level and Duration list their options as
// radio rows and Languages as tick rows (several at once); the tab rail
// switches between them and puts a dot on a tab that has a value picked.
// Clear drops every pick, Apply closes the sheet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/explore_filter_constants.dart';
import '../models/explore_filter_tab.dart';
import '../repositories/data_repository.dart';
import 'explore_filter_category_grid.dart';
import 'explore_filter_option_list.dart';
import 'explore_filter_tab_rail.dart';

class ExploreFilterSheet extends StatelessWidget {
  const ExploreFilterSheet({super.key});

  static void show() {
    Get.bottomSheet(
      const ExploreFilterSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) {
    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(shrinkWrapHeight: true, child: const _Frame()),
    );
  }
}

// The white sheet, 24 round at the top. It is as high as Figma's frame, plus
// the system navigation inset, which the bottom bar's own background covers.
// It holds the open tab and the options picked in each option tab.
class _Frame extends StatefulWidget {
  const _Frame();

  @override
  State<_Frame> createState() => _FrameState();
}

class _FrameState extends State<_Frame> {
  ExploreFilterTab _tab = ExploreFilterTab.categories;

  // The picked options of each option tab, by position; a tab with no entry
  // (or an empty one) has nothing picked.
  final Map<ExploreFilterTab, Set<int>> _picked = {};

  void _openTab(ExploreFilterTab tab) => setState(() => _tab = tab);

  // A tap ticks or unticks in a multi-select tab and replaces the pick in a
  // single-choice one.
  void _tap(int index) {
    setState(() {
      final picked = _picked.putIfAbsent(_tab, () => {});
      if (!_tab.multiSelect) {
        picked
          ..clear()
          ..add(index);
      } else if (!picked.remove(index)) {
        picked.add(index);
      }
    });
  }

  void _clear() => setState(_picked.clear);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SizedBox(
      height: ExploreFilterConstants.sheetHeight + bottomInset,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceBright,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(ThemeConstants.radius24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Heading(),
            Expanded(
              child: _Body(
                tab: _tab,
                // The open tab shows its own pick in the list, so the dot is
                // for the others.
                indicated: {
                  for (final entry in _picked.entries)
                    if (entry.key != _tab && entry.value.isNotEmpty) entry.key,
                },
                picked: _picked[_tab] ?? const {},
                onTabSelected: _openTab,
                onTapped: _tap,
              ),
            ),
            _BottomAction(onClear: _clear),
          ],
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the info and the close button 10
// apart. The title is centered on the 48 icon box; the close button sits at
// the top.
class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing10,
        children: [
          Expanded(
            child: Row(
              spacing: ThemeConstants.spacing16,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(
                      ThemeConstants.radius12,
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsetsDirectional.all(
                      ThemeConstants.spacing12,
                    ),
                    child: HomeSvgIcon(
                      AssetsConstants.categoryCoursesFilter,
                      size: ThemeConstants.iconSize24,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    LabelKeys.exploreFilterTitle.tr,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SheetCloseButton(),
        ],
      ),
    );
  }
}

// Figma's "Container": the tab rail beside the open tab's options, which
// scroll when a short screen leaves them too little room. Switching tabs
// cross-fades the options.
class _Body extends StatelessWidget {
  const _Body({
    required this.tab,
    required this.indicated,
    required this.picked,
    required this.onTabSelected,
    required this.onTapped,
  });

  final ExploreFilterTab tab;
  final Set<ExploreFilterTab> indicated;
  final Set<int> picked;
  final ValueChanged<ExploreFilterTab> onTabSelected;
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
            duration: ThemeConstants.selectionDuration,
            layoutBuilder: _fillLayout,
            child: SingleChildScrollView(
              key: ValueKey(tab),
              child: _Pane(tab: tab, picked: picked, onTapped: onTapped),
            ),
          ),
        ),
      ],
    );
  }

  // Each pane fills the area beside the rail (the default layout would center
  // it), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(
      alignment: AlignmentDirectional.topStart,
      children: [...previous, ?current],
    );
  }
}

// Figma's "Tab View" for the open tab.
class _Pane extends StatelessWidget {
  const _Pane({
    required this.tab,
    required this.picked,
    required this.onTapped,
  });

  final ExploreFilterTab tab;
  final Set<int> picked;
  final ValueChanged<int> onTapped;

  static const ExploreFilterRepository _repository = ExploreFilterRepository();

  @override
  Widget build(BuildContext context) {
    return switch (tab) {
      ExploreFilterTab.categories => Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: ExploreFilterCategoryGrid(
          categories: _repository.getCategories(),
          selected: picked,
          onTapped: onTapped,
        ),
      ),
      _ => ExploreFilterOptionList(
        options: _repository.getOptions(tab),
        selected: picked,
        multiSelect: tab.multiSelect,
        onTapped: onTapped,
      ),
    };
  }
}

// Figma's "Bottom Action": Clear (drawn grayed out, as in every Figma frame,
// but tappable) and Apply, side by side, with the soft shadow cast up over the
// options.
class _BottomAction extends StatelessWidget {
  const _BottomAction({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetBottomAction(
      boxShadow: [
        BoxShadow(
          color: colorScheme.shadow.withValues(
            alpha: ExploreFilterConstants.shadowAlpha,
          ),
          offset: const Offset(0, -ExploreFilterConstants.shadowOffsetY),
          blurRadius: ExploreFilterConstants.shadowBlur,
        ),
      ],
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          Expanded(
            child: CourseDetailsPill(
              label: LabelKeys.exploreFilterClear.tr,
              color: colorScheme.surfaceDim,
              labelColor: colorScheme.onSurfaceVariant,
              onTap: onClear,
            ),
          ),
          Expanded(
            child: CourseDetailsPill(
              label: LabelKeys.exploreFilterApply.tr,
              color: colorScheme.inverseSurface,
              labelColor: colorScheme.onInverseSurface,
              onTap: Get.back,
            ),
          ),
        ],
      ),
    );
  }
}
