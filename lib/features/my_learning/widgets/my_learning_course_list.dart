// ────────────────────────────────────────────────────────────────
// MyLearningCourseList
// Figma's "List": the course cards in a lazily built scrolling list, 16 round
// them and 12 apart — one column on phones, two to a row once the content
// column is wide enough, in a column that stops growing past the tablet max
// width. With the bottom bar showing, the Scaffold has already taken the
// system navigation inset off the area's end.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';

class MyLearningCourseList extends StatelessWidget {
  const MyLearningCourseList({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
  });

  /// How many course cards there are.
  final int itemCount;

  /// Builds the card at an index; called only for the rows in or near view.
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // The content column AppScrollBody lays the cards in: capped at the
        // tablet width, inside the side insets, less its 16 a side.
        final padding = MediaQuery.paddingOf(context);
        final contentWidth =
            math.min(
              AppLayout.contentMaxWidth,
              constraints.maxWidth - padding.left - padding.right,
            ) -
            2 * AppSpacing.s4;
        final columns = contentWidth >= MyLearningConstants.twoColumnMinWidth
            ? MyLearningConstants.twoColumns
            : 1;

        return AppScrollBody.builder(
          spacing: AppSpacing.s3,
          itemCount: (itemCount / columns).ceil(),
          itemBuilder: (context, row) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s3,
            children: [
              for (var column = 0; column < columns; column++)
                Expanded(
                  child: row * columns + column < itemCount
                      ? itemBuilder(context, row * columns + column)
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        );
      },
    );
  }
}
