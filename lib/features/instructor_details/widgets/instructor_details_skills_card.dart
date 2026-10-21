// ────────────────────────────────────────────────────────────────
// InstructorDetailsSkillsCard
// Figma's "Top Skills" card (radius 20): the heading above the instructor's
// skills, each on a ticked row.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bullet_item.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class InstructorDetailsSkillsCard extends StatelessWidget {
  const InstructorDetailsSkillsCard({required this.skills, super.key});

  final List<String> skills;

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
            AppStrings.instructorDetailsSkillsHeading.tr,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s2,
            children: [for (final skill in skills) AppBulletItem(text: skill)],
          ),
        ],
      ),
    );
  }
}
