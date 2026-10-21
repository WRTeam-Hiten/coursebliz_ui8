// ────────────────────────────────────────────────────────────────
// AppCourseButtons
// Like (heart) + "Enroll Now", the action row under a course's price on the
// course-list and recommended cards. A course the user already has swaps them
// for a play button + "View Course", which open the course in My Course.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button_surface.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/commons/widgets/favorite_heart_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/favorites_service.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// The like and Enroll Now buttons under a course card's price (play and View Course once enrolled).
class AppCourseButtons extends StatelessWidget {
  /// The buttons for [course].
  const AppCourseButtons({required this.course, super.key});

  /// The course Enroll Now opens Checkout for.
  final Course course;

  static const double _buttonHorizontalPadding = 16;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnrolled = course.isEnrolled;
    // A bought course's play button and View Course open the course itself.
    void openMyCourse() => AppNavigator.openMyCourse(course: course);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        // 42 drawn; taps count across 44.
        AppTapTarget(
          child: AppButtonSurface(
            color: colorScheme.surfaceContainerLow,
            onTap: isEnrolled
                ? openMyCourse
                : () => FavoritesService.instance.toggle(course.favoriteKey),
            padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
            child: isEnrolled
                ? Semantics(
                    label: AppStrings.commonOpenCourse.tr,
                    child: const AppIcon(
                      AppAssets.allInstructorsPlay,
                      size: AppIconSize.s18,
                    ),
                  )
                : FavoriteHeartIcon(favoriteKey: course.favoriteKey),
          ),
        ),
        Expanded(
          child: AppButtonSurface(
            color: colorScheme.primaryContainer,
            onTap: isEnrolled
                ? openMyCourse
                : () => AppNavigator.openCheckout(course),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppCourseButtons._buttonHorizontalPadding,
              vertical: AppSpacing.s3,
            ),
            child: Center(
              // Scales down if a narrow card or larger text leaves the button
              // less than the label and its 16 padding need.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  (isEnrolled
                          ? AppStrings.homeViewCourse
                          : AppStrings.homeEnrollNow)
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
