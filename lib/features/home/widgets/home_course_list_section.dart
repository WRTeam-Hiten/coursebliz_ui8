// ────────────────────────────────────────────────────────────────
// HomeCourseListSection
// Gray panel: "Start your learning" heading > course cards (see
// HomeCourseList).
// ────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../category_courses/models/category_listing.dart';
import '../models/home_course.dart';
import 'home_course_list.dart';
import 'home_section.dart';

class HomeCourseListSection extends StatelessWidget {
  const HomeCourseListSection({super.key, required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: LabelKeys.homeCoursesHeading.tr,
      viewAllIcon: AssetsConstants.homeArrowRightDark,
      onViewAll: () => Get.toNamed(
        AppRoutes.categoryCourses,
        arguments: CategoryListing(
          title: LabelKeys.homeCoursesHeading.tr,
          filters: const [],
          courses: courses,
        ),
      ),
      child: HomeCourseList(courses: courses),
    );
  }
}
