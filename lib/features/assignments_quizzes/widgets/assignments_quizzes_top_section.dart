// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesTopSection
// White header pinned above the scrolling body: status-bar space > app bar
// (round back button + "Assignments & Quizzes" title).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/assignments_quizzes_constants.dart';

class AssignmentsQuizzesTopSection extends StatelessWidget {
  const AssignmentsQuizzesTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final topPadding = ScreenSize.topInset(
      context,
      AssignmentsQuizzesConstants.statusBarMinHeight,
    );

    return ColoredBox(
      color: colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          child: SizedBox(
            height: AssignmentsQuizzesConstants.appBarHeight,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: ThemeConstants.spacing16,
              ),
              child: Row(
                spacing: ThemeConstants.spacing16,
                children: [
                  CategoryCoursesIconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: Get.back,
                    child: const CategoryCoursesBackArrow(),
                  ),
                  // A short title in a fixed-height bar: it shrinks to fit on a
                  // narrow phone or with large text instead of being cut off.
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        LabelKeys.assignmentsQuizzesTitle.tr,
                        maxLines: 1,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: colorScheme.onSurface),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
