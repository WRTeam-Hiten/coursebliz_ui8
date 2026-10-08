// ────────────────────────────────────────────────────────────────
// CourseDetailsCover
// Figma's "Media": the course image, a square on a tall screen, with rounded top
// corners and the round white back button over its top corner. A short screen
// (a phone on its side) gets a shorter frame, which crops the image.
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
    required this.height,
  });

  final String imageAsset;

  // The frame's height; it is as wide as the content.
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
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
