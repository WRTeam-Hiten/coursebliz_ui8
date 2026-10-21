// ────────────────────────────────────────────────────────────────
// HomeInstructorSection
// White panel: "Our Top Instructors" heading > a horizontal strip of
// instructor cards (photo, rating, name, role, courses + students) that
// scrolls edge to edge. A card opens its instructor's details.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_horizontal_strip.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/widgets/home_section.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class HomeInstructorSection extends StatelessWidget {
  const HomeInstructorSection({required this.instructors, super.key});

  final List<Instructor> instructors;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      title: AppStrings.homeInstructorsHeading.tr,
      onViewAll: () => Get.toNamed<void>(AppRoutes.allInstructors),
      fullBleedChild: true,
      child: AppHorizontalStrip(
        children: [
          for (final instructor in instructors)
            _InstructorCard(instructor: instructor),
        ],
      ),
    );
  }
}

class _InstructorCard extends StatelessWidget {
  const _InstructorCard({required this.instructor});

  final Instructor instructor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: HomeConstants.instructorCardWidth,
      child: AppCard(
        borderColor: Theme.of(context).colorScheme.outlineVariant,
        onTap: () => AppNavigator.openInstructor(instructor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            _InstructorInfo(instructor: instructor),
            _InstructorStats(instructor: instructor),
          ],
        ),
      ),
    );
  }
}

class _InstructorInfo extends StatelessWidget {
  const _InstructorInfo({required this.instructor});

  final Instructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        AppThumbnail(
          asset: instructor.imageAsset,
          size: HomeConstants.instructorImageSize,
          radius: AppRadius.sm,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
            children: [
              AppIconLabel(
                icon: AppAssets.homeStar,
                label: NumberFormatters.rating(instructor.rating),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sHalf,
                children: [
                  Text(
                    instructor.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    instructor.role,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InstructorStats extends StatelessWidget {
  const _InstructorStats({required this.instructor});

  final Instructor instructor;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: _InstructorStat(
            icon: AppAssets.homeInstructorCourses,
            label: AppStrings.homeInstructorCourses.trParams({
              'count': '${instructor.courses}',
            }),
          ),
        ),
        Expanded(
          child: _InstructorStat(
            icon: AppAssets.homeInstructorStudents,
            label: AppStrings.homeInstructorStudents.trParams({
              'count': NumberFormatters.compactCount(instructor.students),
            }),
          ),
        ),
      ],
    );
  }
}

// Figma keeps each stat on one line in its half of the card. The FittedBox
// keeps it whole: Figma's own numbers set the figures a pixel wider than the
// half, so they are scaled to it rather than cut off.
class _InstructorStat extends StatelessWidget {
  const _InstructorStat({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: AppIconLabel(
        icon: icon,
        label: label,
        spacing: AppSpacing.s1Half,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
