// ────────────────────────────────────────────────────────────────
// CourseDetailsOutcomesCard
// Figma's "Actions Container": the Outcomes | Requirements tab strip (Outcomes
// selected) above the list of ticked outcomes. Tapping Requirements swaps the
// list for the course's requirements; the height springs between the two while
// they cross-fade.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/spring_curve.dart';
import '../../../commons/widgets/segmented_tabs.dart';
import '../../../commons/widgets/tick_list_item.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/course_details_constants.dart';
import 'course_details_card.dart';

class CourseDetailsOutcomesCard extends StatefulWidget {
  const CourseDetailsOutcomesCard({
    super.key,
    required this.outcomes,
    required this.requirements,
  });

  final List<String> outcomes;
  final List<String> requirements;

  @override
  State<CourseDetailsOutcomesCard> createState() =>
      _CourseDetailsOutcomesCardState();
}

class _CourseDetailsOutcomesCardState extends State<CourseDetailsOutcomesCard> {
  int _selectedIndex = CourseDetailsConstants.selectedTabIndex;

  @override
  Widget build(BuildContext context) {
    final items = _selectedIndex == CourseDetailsConstants.selectedTabIndex
        ? widget.outcomes
        : widget.requirements;

    return CourseDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          SegmentedTabs(
            labels: [
              LabelKeys.courseDetailsTabOutcomes.tr,
              LabelKeys.courseDetailsTabRequirements.tr,
            ],
            selectedIndex: _selectedIndex,
            onSelected: (index) => setState(() => _selectedIndex = index),
          ),
          AnimatedSize(
            duration: SpringCurve.spatialDefault.duration,
            curve: SpringCurve.spatialDefault,
            alignment: AlignmentDirectional.topStart,
            child: AnimatedSwitcher(
              duration: ThemeConstants.selectionDuration,
              layoutBuilder: (current, previous) => Stack(
                alignment: AlignmentDirectional.topStart,
                children: [...previous, ?current],
              ),
              child: Column(
                key: ValueKey(_selectedIndex),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: ThemeConstants.spacing8,
                children: [for (final item in items) TickListItem(text: item)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
