// ────────────────────────────────────────────────────────────────
// HomeCourseStatsRow
// Rating (takes the slack) | duration | students — the stat line under or
// over a course title on the course-list and recommended cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../models/home_course.dart';
import 'home_icon_label.dart';

class HomeCourseStatsRow extends StatelessWidget {
  const HomeCourseStatsRow({super.key, required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Row(
      spacing: ThemeConstants.spacing10,
      children: [
        // The rating gets what the other two leave; the FittedBox only steps
        // in when a larger text size makes them take more than that.
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: HomeIconLabel(
              icon: AssetsConstants.homeStar,
              label: NumberFormatters.rating(course.rating),
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ),
        HomeIconLabel(
          icon: AssetsConstants.homeTimer,
          label: LabelKeys.homeDurationDays.trParams({
            'count': '${course.durationDays}',
          }),
          style: statStyle,
        ),
        HomeIconLabel(
          icon: AssetsConstants.homeUsers,
          label: NumberFormatters.compactCount(course.students),
          style: statStyle,
        ),
      ],
    );
  }
}
