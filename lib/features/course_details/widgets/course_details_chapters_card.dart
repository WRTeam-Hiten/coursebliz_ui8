// ────────────────────────────────────────────────────────────────
// CourseDetailsChaptersCard
// Figma's "Details Container": the "Course Details" heading with its chapter
// count | hours line, a hairline, then the chapter list.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_icon_label.dart';
import '../models/course_details_chapter.dart';
import 'course_details_card.dart';
import 'course_details_chapter_list.dart';

class CourseDetailsChaptersCard extends StatelessWidget {
  const CourseDetailsChaptersCard({
    super.key,
    required this.chapters,
    required this.durationHours,
  });

  final List<CourseDetailsChapter> chapters;
  final int durationHours;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final summaryStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurface,
    );

    return CourseDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                LabelKeys.courseDetailsHeading.tr,
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              // The two counts scale down on a phone too narrow for them
              // instead of overflowing.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: IntrinsicHeight(
                  child: Row(
                    spacing: ThemeConstants.spacing12,
                    children: [
                      HomeIconLabel(
                        icon: AssetsConstants.homeBook,
                        label: LabelKeys.courseDetailsChaptersCount.trParams({
                          'count': '${chapters.length}',
                        }),
                        style: summaryStyle,
                        spacing: ThemeConstants.spacing6,
                      ),
                      const VerticalDivider(
                        width: ThemeConstants.dividerThickness,
                        thickness: ThemeConstants.dividerThickness,
                      ),
                      HomeIconLabel(
                        icon: AssetsConstants.homeSmallTimer,
                        label: LabelKeys.courseDetailsHoursCount.trParams({
                          'count': '$durationHours',
                        }),
                        style: summaryStyle,
                        spacing: ThemeConstants.spacing6,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Hairline(),
          CourseDetailsChapterList(chapters: chapters),
        ],
      ),
    );
  }
}
