// ────────────────────────────────────────────────────────────────
// InstructorDetailsAboutCard
// Figma's "About" card (radius 20): the "Hello Visitor" heading above the
// instructor's introduction.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_card.dart';

class InstructorDetailsAboutCard extends StatelessWidget {
  const InstructorDetailsAboutCard({super.key, required this.about});

  final String about;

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
            LabelKeys.instructorDetailsAboutHeading.tr,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          Text(
            about,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
