// ────────────────────────────────────────────────────────────────
// BackTopBar
// The white header of a pushed screen, pinned above its body: status-bar
// space > app bar (round back button + a bold title). The title shrinks to fit
// a narrow phone or large text instead of being cut off.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/theme_constants.dart';
import '../../features/category_courses/widgets/category_courses_back_arrow.dart';
import '../../features/category_courses/widgets/category_courses_icon_button.dart';
import '../../features/home/widgets/home_content_width.dart';

class BackTopBar extends StatelessWidget {
  const BackTopBar({super.key, required this.title});

  // Already translated by the screen.
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topPadding = math.max(
      ThemeConstants.statusBarMinHeight,
      MediaQuery.paddingOf(context).top,
    );

    return ColoredBox(
      color: theme.colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: EdgeInsetsDirectional.only(top: topPadding),
        child: HomeContentWidth(
          child: SizedBox(
            height: ThemeConstants.appBarHeight,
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
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        title,
                        maxLines: 1,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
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
