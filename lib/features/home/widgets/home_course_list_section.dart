// ────────────────────────────────────────────────────────────────
// HomeCourseListSection
// Gray panel: "Start your learning" heading > course cards (see
// AppCourseGrid).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/features/home/widgets/home_section.dart';
import 'package:get/get.dart';

class HomeCourseListSection extends StatelessWidget {
  const HomeCourseListSection({required this.courses, super.key});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: AppStrings.homeCoursesHeading.tr,
      viewAllIcon: AppAssets.homeArrowRightDark,
      onViewAll: () => AppNavigator.openCourseListing(
        CategoryListing(
          title: AppStrings.homeCoursesHeading.tr,
          filters: const [],
          courses: courses,
        ),
      ),
      child: AppCourseGrid(courses: courses),
    );
  }
}
