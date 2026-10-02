// ────────────────────────────────────────────────────────────────
// InstructorDetailsCover
// Figma's "Preview Media": the instructor's 16:9 preview image with the round
// white back button over its top corner.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';
import '../constants/instructor_details_constants.dart';

class InstructorDetailsCover extends StatelessWidget {
  const InstructorDetailsCover({
    super.key,
    required this.imageAsset,
    required this.height,
  });

  final String imageAsset;

  // The frame's height (the content width at 16:9).
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The image is laid out in a box taller than the frame and centered
          // in it, so the frame clips whatever of it sticks out, as in Figma.
          ClipRect(
            child: OverflowBox(
              minHeight: 0,
              maxHeight: double.infinity,
              child: AspectRatio(
                aspectRatio: InstructorDetailsConstants.coverImageAspectRatio,
                child: Image.asset(imageAsset, fit: BoxFit.contain),
              ),
            ),
          ),
          // Figma's top app bar: 12 above the 40 back button, 16 in.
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
