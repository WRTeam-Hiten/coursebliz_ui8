// ────────────────────────────────────────────────────────────────
// CourseDetailsOutcomesCard
// Figma's "Actions Container": the Outcomes | Requirements tab strip (Outcomes
// selected) above the list of ticked outcomes. Tapping Requirements swaps the
// list for the course's requirements; the height springs between the two while
// they cross-fade.
// Local state: the selected tab.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bullet_item.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_segmented_tabs.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/course_details/constants/course_details_constants.dart';
import 'package:foxora/utils/spring_curve.dart';
import 'package:get/get.dart';

class CourseDetailsOutcomesCard extends StatefulWidget {
  const CourseDetailsOutcomesCard({
    required this.outcomes,
    required this.requirements,
    super.key,
  });

  final List<String> outcomes;
  final List<String> requirements;

  @override
  State<CourseDetailsOutcomesCard> createState() =>
      _CourseDetailsOutcomesCardState();
}

class _CourseDetailsOutcomesCardState extends State<CourseDetailsOutcomesCard> {
  int _selectedIndex = CourseDetailsConstants.outcomesTabIndex;

  @override
  Widget build(BuildContext context) {
    final items = _selectedIndex == CourseDetailsConstants.outcomesTabIndex
        ? widget.outcomes
        : widget.requirements;

    return AppDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          AppSegmentedTabs(
            labels: [
              AppStrings.courseDetailsTabOutcomes.tr,
              AppStrings.courseDetailsTabRequirements.tr,
            ],
            selectedIndex: _selectedIndex,
            onSelected: (index) => setState(() => _selectedIndex = index),
          ),
          AnimatedSize(
            duration: SpringCurve.spatialDefault.duration,
            curve: SpringCurve.spatialDefault,
            alignment: AlignmentDirectional.topStart,
            child: AnimatedSwitcher(
              duration: AppDurations.selection,
              layoutBuilder: (current, previous) => Stack(
                children: [...previous, ?current],
              ),
              child: Column(
                key: ValueKey(_selectedIndex),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s2,
                children: [for (final item in items) AppBulletItem(text: item)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
