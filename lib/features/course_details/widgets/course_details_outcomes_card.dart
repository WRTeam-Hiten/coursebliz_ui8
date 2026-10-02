// ────────────────────────────────────────────────────────────────
// CourseDetailsOutcomesCard
// Figma's "Actions Container": the Outcomes | Requirements tab strip (Outcomes
// selected) above the list of ticked outcomes.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/segmented_tabs.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/course_details_constants.dart';
import 'course_details_card.dart';

class CourseDetailsOutcomesCard extends StatelessWidget {
  const CourseDetailsOutcomesCard({super.key, required this.outcomes});

  final List<String> outcomes;

  @override
  Widget build(BuildContext context) {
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
            selectedIndex: CourseDetailsConstants.selectedTabIndex,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing8,
            children: [for (final outcome in outcomes) _Outcome(text: outcome)],
          ),
        ],
      ),
    );
  }
}

class _Outcome extends StatelessWidget {
  const _Outcome({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ThemeConstants.spacing10,
      children: [
        const HomeSvgIcon(
          AssetsConstants.courseDetailsTick,
          size: ThemeConstants.iconSize24,
        ),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
