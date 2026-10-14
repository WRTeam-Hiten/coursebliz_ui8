// ────────────────────────────────────────────────────────────────
// HomeCourseButtons
// Like (heart) + "Enroll Now", the action row under a course's price on the
// course-list and recommended cards. A course the user already has swaps them
// for a play button + "View Course", which open the course in My Course.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/favorite_heart_icon.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/theme_constants.dart';
import '../../favorite_courses/controllers/favorites_controller.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_button_surface.dart';
import 'home_svg_icon.dart';

class HomeCourseButtons extends StatelessWidget {
  const HomeCourseButtons({super.key, required this.course});

  // The course Enroll Now opens Checkout for.
  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnrolled = course.isEnrolled;
    // A bought course's play button and View Course open the course itself.
    void openMyCourse() => Get.toNamed(AppRoutes.myCourse, arguments: course);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        HomeButtonSurface(
          color: colorScheme.surfaceContainerLow,
          onTap: isEnrolled
              ? openMyCourse
              : () => FavoritesController.to.toggle(course.favoriteKey),
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
          child: isEnrolled
              ? const HomeSvgIcon(
                  AssetsConstants.allInstructorsPlay,
                  size: ThemeConstants.iconSize18,
                )
              : FavoriteHeartIcon(favoriteKey: course.favoriteKey),
        ),
        Expanded(
          child: HomeButtonSurface(
            color: colorScheme.primaryContainer,
            onTap: isEnrolled
                ? openMyCourse
                : () => Get.toNamed(AppRoutes.checkout, arguments: course),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HomeConstants.courseButtonHorizontalPadding,
              vertical: ThemeConstants.spacing12,
            ),
            child: Center(
              // Scales down if a narrow card or larger text leaves the button
              // less than the label and its 16 padding need.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  (isEnrolled
                          ? LabelKeys.homeViewCourse
                          : LabelKeys.homeEnrollNow)
                      .tr,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(color: colorScheme.primary),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
