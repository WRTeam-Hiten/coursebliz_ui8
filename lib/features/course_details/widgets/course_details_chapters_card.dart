// ────────────────────────────────────────────────────────────────
// CourseDetailsChaptersCard
// Figma's "Details Container": the "Course Details" heading with its chapter
// count | hours line, a hairline, then the chapter list. Each count keeps to
// one line and ends in an ellipsis when a narrow phone or large text leaves
// no room.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course_details_chapter.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/course_details/widgets/course_details_chapter_list.dart';
import 'package:get/get.dart';

class CourseDetailsChaptersCard extends StatelessWidget {
  const CourseDetailsChaptersCard({
    required this.chapters,
    required this.durationHours,
    super.key,
  });

  final List<CourseDetailsChapter> chapters;
  final int durationHours;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                AppStrings.courseDetailsHeading.tr,
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              IntrinsicHeight(
                child: Row(
                  spacing: AppSpacing.s3,
                  children: [
                    Flexible(
                      child: _Count(
                        icon: AppAssets.homeBook,
                        label: AppStrings.courseDetailsChaptersCount.trParams({
                          'count': '${chapters.length}',
                        }),
                      ),
                    ),
                    const VerticalDivider(
                      width: AppStroke.thin,
                      thickness: AppStroke.thin,
                    ),
                    Flexible(
                      child: _Count(
                        icon: AppAssets.homeSmallTimer,
                        label: AppStrings.courseDetailsHoursCount.trParams({
                          'count': '$durationHours',
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const AppHairline(),
          CourseDetailsChapterList(chapters: chapters),
        ],
      ),
    );
  }
}

// A 16 icon and a one-line count, 6 apart.
class _Count extends StatelessWidget {
  const _Count({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s1Half,
      children: [
        AppIcon(icon, size: AppIconSize.s16),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
