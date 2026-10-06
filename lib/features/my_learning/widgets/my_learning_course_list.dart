// ────────────────────────────────────────────────────────────────
// MyLearningCourseList
// Figma's "List": the course cards in a scrolling area, 16 round them and 12
// apart — one column on phones, two on tablets, in a column that stops
// growing past the tablet max width. With the bottom bar showing, the Scaffold
// has already taken the system navigation inset off the area's end.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/constants/home_constants.dart';
import '../../home/widgets/home_content_width.dart';

class MyLearningCourseList extends StatelessWidget {
  const MyLearningCourseList({super.key, required this.cards});

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: HomeContentWidth(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
          child: FadeSlideIn(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns =
                    constraints.maxWidth >=
                        HomeConstants.courseTwoColumnMinWidth
                    ? HomeConstants.courseTwoColumns
                    : 1;
                final itemWidth =
                    (constraints.maxWidth -
                        ThemeConstants.spacing12 * (columns - 1)) /
                    columns;

                return Wrap(
                  spacing: ThemeConstants.spacing12,
                  runSpacing: ThemeConstants.spacing12,
                  children: [
                    for (final card in cards)
                      SizedBox(width: itemWidth, child: card),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
