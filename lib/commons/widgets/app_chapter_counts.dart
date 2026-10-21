import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_step_divider.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// An AppChapterRow's "12 Lectures | 3 Assessment" line, each count on one
/// line ending in an ellipsis. Internal to AppChapterRow.
class AppChapterCounts extends StatelessWidget {
  /// The [lectures] and [assessments] counts; a null [dividerHeight]
  /// stretches the divider to the line's height.
  const AppChapterCounts({
    required this.lectures,
    required this.assessments,
    required this.dividerHeight,
    super.key,
  });

  /// The number of lectures.
  final int lectures;

  /// The number of assessments.
  final int assessments;

  /// The divider's fixed height; null stretches it.
  final double? dividerHeight;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    final dividerHeight = this.dividerHeight;
    final row = Row(
      spacing: AppSpacing.s2Half,
      children: [
        Flexible(
          child: Text(
            AppStrings.homeLecturesCount.trParams({'count': '$lectures'}),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        if (dividerHeight == null)
          const AppStepDivider.stretch()
        else
          AppStepDivider(height: dividerHeight),
        Flexible(
          child: Text(
            AppStrings.homeAssessmentCount.trParams({
              'count': '$assessments',
            }),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );

    return dividerHeight == null ? IntrinsicHeight(child: row) : row;
  }
}
