// ────────────────────────────────────────────────────────────────
// HomeRecommendedSection
// Tinted panel: "Recommended for you" heading > a horizontal strip of tall
// course cards (see AppCourseStrip) that scrolls edge to edge.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_course_strip.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/features/home/widgets/home_section.dart';
import 'package:get/get.dart';

class HomeRecommendedSection extends StatelessWidget {
  const HomeRecommendedSection({required this.courses, super.key});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.primaryFixed,
      title: AppStrings.homeRecommendedHeading.tr,
      onViewAll: () => AppNavigator.openCourseListing(
        CategoryListing(
          title: AppStrings.homeRecommendedHeading.tr,
          filters: const [],
          courses: courses,
        ),
      ),
      fullBleedChild: true,
      child: AppCourseStrip(courses: courses),
    );
  }
}
