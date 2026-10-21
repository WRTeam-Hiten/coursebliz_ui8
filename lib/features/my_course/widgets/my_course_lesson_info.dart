// ────────────────────────────────────────────────────────────────
// MyCourseLessonInfo
// A lecture's title over its length (a 16 timer icon and "00:42:18"), 4
// apart. Shared by the playing lesson's list and the Chapter Details sheet.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';
import 'package:foxora/features/my_course/utils/my_course_formatters.dart';

class MyCourseLessonInfo extends StatelessWidget {
  const MyCourseLessonInfo({required this.lesson, super.key});

  final MyCourseLesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s1,
      children: [
        Text(
          lesson.title,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1,
          children: [
            const AppIcon(AppAssets.homeTimer, size: AppIconSize.s16),
            Text(
              MyCourseFormatters.clock(lesson.duration),
              maxLines: 1,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
