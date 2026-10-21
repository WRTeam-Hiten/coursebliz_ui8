// ────────────────────────────────────────────────────────────────
// AppCourseStatsRow
// Rating (takes the slack) | duration | students — the stat line under or
// over a course title on the course-list and recommended cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/commons/widgets/app_scale_down_to_width.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

/// A course's lessons, duration and rating in one row.
class AppCourseStatsRow extends StatelessWidget {
  /// Shows the stats of [course].
  const AppCourseStatsRow({required this.course, super.key});

  /// The course whose stats are shown.
  final Course course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    // The rating gets what the other two leave. When the column is narrower
    // than the three groups need (a 360 phone, or larger text), the whole row
    // scales down to fit rather than overflowing; IntrinsicWidth gives the
    // Expanded a finite natural width to measure the row by. AppScaleDownToWidth
    // rather than a LayoutBuilder + FittedBox, because the recommended cards
    // sit in an IntrinsicHeight strip, which a LayoutBuilder cannot be
    // measured by.
    return AppScaleDownToWidth(
      child: IntrinsicWidth(
        child: Row(
          spacing: AppSpacing.s2Half,
          children: [
            Expanded(
              child: AppIconLabel(
                icon: AppAssets.homeStar,
                label: NumberFormatters.rating(course.rating),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            AppIconLabel(
              icon: AppAssets.homeTimer,
              label: AppStrings.homeDurationDays.trParams({
                'count': '${course.durationDays}',
              }),
              style: statStyle,
            ),
            AppIconLabel(
              icon: AppAssets.homeUsers,
              label: NumberFormatters.compactCount(course.students),
              style: statStyle,
            ),
          ],
        ),
      ),
    );
  }
}
