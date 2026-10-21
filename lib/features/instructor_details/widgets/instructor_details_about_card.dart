// ────────────────────────────────────────────────────────────────
// InstructorDetailsAboutCard
// Figma's "About" card (radius 20): the "Hello Visitor" heading above the
// instructor's introduction.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class InstructorDetailsAboutCard extends StatelessWidget {
  const InstructorDetailsAboutCard({required this.about, super.key});

  final String about;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppDetailsCard(
      radius: AppRadius.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          Text(
            AppStrings.instructorDetailsAboutHeading.tr,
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
