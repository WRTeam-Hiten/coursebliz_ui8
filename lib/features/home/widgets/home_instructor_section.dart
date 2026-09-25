// ────────────────────────────────────────────────────────────────
// HomeInstructorSection
// White panel: "Our Top Instructors" heading > a horizontal strip of
// instructor cards (photo, rating, name, role, courses + students) that
// scrolls edge to edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../constants/home_constants.dart';
import '../models/home_instructor.dart';
import 'home_card.dart';
import 'home_content_width.dart';
import 'home_icon_label.dart';
import 'home_section.dart';
import 'home_thumbnail.dart';

class HomeInstructorSection extends StatelessWidget {
  const HomeInstructorSection({super.key, required this.instructors});

  final List<HomeInstructor> instructors;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      title: LabelKeys.homeInstructorsHeading.tr,
      fullBleedChild: true,
      child: _InstructorStrip(instructors: instructors),
    );
  }
}

class _InstructorStrip extends StatelessWidget {
  const _InstructorStrip({required this.instructors});

  final List<HomeInstructor> instructors;

  @override
  Widget build(BuildContext context) {
    // Figma's 358-wide container holds 3 cards of 254, so it overflows and
    // scrolls. On tablets the content column is centered; line the first
    // card up with it while the strip itself scrolls edge to edge.
    return LayoutBuilder(
      builder: (context, constraints) {
        final inset =
            ThemeConstants.spacing16 +
            HomeContentWidth.sideInset(constraints.maxWidth);

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(horizontal: inset),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing16,
            children: [
              for (final instructor in instructors)
                _InstructorCard(instructor: instructor),
            ],
          ),
        );
      },
    );
  }
}

class _InstructorCard extends StatelessWidget {
  const _InstructorCard({required this.instructor});

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: HomeConstants.instructorCardWidth,
      child: HomeCard(
        borderColor: Theme.of(context).colorScheme.outlineVariant,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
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

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        HomeThumbnail(
          asset: instructor.imageAsset,
          size: HomeConstants.instructorImageSize,
          radius: ThemeConstants.radius8,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing8,
            children: [
              HomeIconLabel(
                icon: AssetsConstants.homeStar,
                label: NumberFormatters.rating(instructor.rating),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: ThemeConstants.spacing2,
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

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: _InstructorStat(
            icon: AssetsConstants.homeInstructorCourses,
            label: LabelKeys.homeInstructorCourses.trParams({
              'count': '${instructor.courses}',
            }),
          ),
        ),
        Expanded(
          child: _InstructorStat(
            icon: AssetsConstants.homeInstructorStudents,
            label: LabelKeys.homeInstructorStudents.trParams({
              'count': NumberFormatters.compactCount(instructor.students),
            }),
          ),
        ),
      ],
    );
  }
}

// Figma keeps each stat on one line at 12; the FittedBox only steps in when
// a larger text size or a longer translation would overflow its half.
class _InstructorStat extends StatelessWidget {
  const _InstructorStat({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: HomeIconLabel(
        icon: icon,
        label: label,
        spacing: ThemeConstants.spacing6,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
