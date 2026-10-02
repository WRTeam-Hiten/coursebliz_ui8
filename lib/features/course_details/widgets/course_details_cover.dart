// ────────────────────────────────────────────────────────────────
// CourseDetailsCover
// Figma's "Media": the course image as a square with rounded top corners and
// the round white back button over its top corner.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';

class CourseDetailsCover extends StatelessWidget {
  const CourseDetailsCover({
    super.key,
    required this.imageAsset,
    required this.size,
  });

  final String imageAsset;

  // The square's side (the content width).
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(ThemeConstants.radius24),
            ),
            child: Image.asset(imageAsset, fit: BoxFit.cover),
          ),
          PositionedDirectional(
            top: ThemeConstants.spacing12,
            start: ThemeConstants.spacing16,
            child: CategoryCoursesIconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: Get.back,
              color: Theme.of(context).colorScheme.surfaceContainerLowest,
              child: const CategoryCoursesBackArrow(),
            ),
          ),
        ],
      ),
    );
  }
}
