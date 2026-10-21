// ────────────────────────────────────────────────────────────────
// AllInstructorsScreen
// What Home's "View All" under "Our Top Instructors" opens: a pinned white
// top bar (back button, title, bare filter icon) above a scrolling list of
// instructor cards, 14 apart, on the Primary/Fixed page background.
// Instructors have no filter in the demo, so the filter icon shows the demo
// notice.
// Local state: the loaded instructors, the error flag and the id of the
// newest load.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/all_instructors/repositories/data_repository.dart';
import 'package:foxora/features/all_instructors/widgets/all_instructors_card.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class AllInstructorsScreen extends StatefulWidget {
  const AllInstructorsScreen({super.key});

  @override
  State<AllInstructorsScreen> createState() => _AllInstructorsScreenState();
}

class _AllInstructorsScreenState extends State<AllInstructorsScreen> {
  static const AllInstructorsRepository _repository =
      AllInstructorsRepository();

  List<InstructorSummary>? _instructors;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final instructors = await _repository.fetchInstructors();
      if (!mounted || requestId != _requestId) return;
      setState(() => _instructors = instructors);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(
        title: AppStrings.allInstructorsTitle.tr,
        trailing: const _FilterButton(),
      ),
      body: AppLoadState<List<InstructorSummary>>(
        data: _instructors,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (instructors) => instructors.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.allInstructorsEmptyTitle.tr,
          message: AppStrings.allInstructorsEmptyMessage.tr,
        ),
        builder: (context, instructors) => AppScrollBody.builder(
          itemCount: instructors.length,
          itemBuilder: (context, index) =>
              AllInstructorsCard(instructor: instructors[index]),
        ),
      ),
    );
  }
}

// The design's bare filter icon; it answers taps across 44 and says it is a
// demo.
class _FilterButton extends StatelessWidget {
  const _FilterButton();

  @override
  Widget build(BuildContext context) {
    return AppTapTarget(
      child: Tooltip(
        message: AppStrings.categoryCoursesFilter.tr,
        child: const AppPressArea(
          onTap: showDemoNotice,
          radius: AppRadius.pill,
          child: AppIcon(
            AppAssets.categoryCoursesFilter,
            size: AppIconSize.s24,
          ),
        ),
      ),
    );
  }
}
