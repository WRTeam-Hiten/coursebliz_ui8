// ────────────────────────────────────────────────────────────────
// ExploreFilterSheet
// Figma's "Chapter Details" bottom sheet, opened by a search bar's filter
// button: the heading (the filter icon, "Filters" and a close button), the
// tab rail beside the open tab's options, and the Clear / Apply pair on its
// own bar at the foot. The white frame is 24 round at the top and Figma's 520
// high plus the system navigation inset, never taller than the screen below
// the status bar (a phone on its side), where the options scroll.
//
// Opens on the Categories tab (the category cards in two columns, several
// pickable at once). Price, Learning level and Duration list their options as
// radio rows and Languages as tick rows (several at once); the tab rail
// switches between them and puts a dot on a tab that has a value picked.
// The sheet opens on the filter in use (`initial`). Clear drops every pick;
// Apply closes the sheet with the picks as a CourseFilter, which `show`
// completes with (null when the sheet is closed any other way).
//
// Local state: the loaded options (with the error flag), the open tab and
// the picked positions of each tab.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_options.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_tab.dart';
import 'package:foxora/features/explore_filter/repositories/data_repository.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_actions.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_body.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_heading.dart';

class ExploreFilterSheet extends StatefulWidget {
  const ExploreFilterSheet({super.key, this.initial = CourseFilter.none});

  /// The picks the sheet opens with.
  final CourseFilter initial;

  /// Shows the sheet on [initial]; completes with the applied filter, or
  /// null when the sheet is closed without Apply.
  static Future<CourseFilter?> show({
    CourseFilter initial = CourseFilter.none,
  }) {
    return AppBottomSheet.show<CourseFilter>(
      ExploreFilterSheet(initial: initial),
    );
  }

  @override
  State<ExploreFilterSheet> createState() => _ExploreFilterSheetState();
}

class _ExploreFilterSheetState extends State<ExploreFilterSheet> {
  static const ExploreFilterRepository _repository = ExploreFilterRepository();

  ExploreFilterOptions? _options;
  bool _hasError = false;
  int _requestId = 0;

  ExploreFilterTab _tab = ExploreFilterTab.categories;

  // The picked options of each tab, by position; a tab with no entry (or an
  // empty one) has nothing picked.
  Map<ExploreFilterTab, Set<int>> _picked = {};

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final options = await _repository.fetchOptions();
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _options = options;
        _picked = options.picksFor(widget.initial);
      });
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  void _openTab(ExploreFilterTab tab) => setState(() => _tab = tab);

  // A tap ticks or unticks in a multi-select tab and replaces the pick in a
  // single-choice one.
  void _tap(int index) {
    setState(() {
      final picked = {...?_picked[_tab]};
      if (!_tab.isMultiSelect) {
        picked
          ..clear()
          ..add(index);
      } else if (!picked.remove(index)) {
        picked.add(index);
      }
      _picked = {..._picked, _tab: picked};
    });
  }

  void _clear() => setState(() => _picked = {});

  // Before the options arrive there is nothing new to apply, so Apply hands
  // back the filter the sheet opened on.
  void _apply() => Navigator.of(
    context,
  ).pop(_options?.toFilter(_picked) ?? widget.initial);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final maxHeight =
        MediaQuery.sizeOf(context).height - MediaQuery.paddingOf(context).top;

    return AppContentWidth(
      shrinkWrapHeight: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SizedBox(
          height: AppLayout.sheetHeight + bottomInset,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceBright,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.xxl),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ExploreFilterHeading(),
                Expanded(
                  child: AppLoadState<ExploreFilterOptions>(
                    data: _options,
                    hasError: _hasError,
                    onRetry: _load,
                    builder: (context, options) => ExploreFilterBody(
                      options: options,
                      tab: _tab,
                      // The open tab shows its own pick in the list, so the
                      // dot is for the others.
                      indicated: {
                        for (final entry in _picked.entries)
                          if (entry.key != _tab && entry.value.isNotEmpty)
                            entry.key,
                      },
                      picked: _picked[_tab] ?? const {},
                      onTabSelected: _openTab,
                      onTapped: _tap,
                    ),
                  ),
                ),
                ExploreFilterActions(onClear: _clear, onApply: _apply),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
