// ────────────────────────────────────────────────────────────────
// InstructorDetailsSkillsCard
// Figma's "Top Skills" card (radius 20): the heading above the instructor's
// skills, each on a ticked row.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/tick_list_item.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_card.dart';

class InstructorDetailsSkillsCard extends StatelessWidget {
  const InstructorDetailsSkillsCard({super.key, required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CourseDetailsCard(
      radius: ThemeConstants.radius20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          Text(
            LabelKeys.instructorDetailsSkillsHeading.tr,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing8,
            children: [for (final skill in skills) TickListItem(text: skill)],
          ),
        ],
      ),
    );
  }
}
