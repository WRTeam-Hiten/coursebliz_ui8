// ────────────────────────────────────────────────────────────────
// HomeRecommendedSection
// Tinted panel: "Recommended for you" heading > a horizontal strip of tall
// course cards (see HomeRecommendedStrip) that scrolls edge to edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../category_courses/models/category_listing.dart';
import '../models/home_course.dart';
import 'home_recommended_strip.dart';
import 'home_section.dart';

class HomeRecommendedSection extends StatelessWidget {
  const HomeRecommendedSection({super.key, required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.primaryFixed,
      title: LabelKeys.homeRecommendedHeading.tr,
      onViewAll: () => Get.toNamed(
        AppRoutes.categoryCourses,
        arguments: CategoryListing(
          title: LabelKeys.homeRecommendedHeading.tr,
          filters: const [],
          courses: courses,
        ),
      ),
      fullBleedChild: true,
      child: HomeRecommendedStrip(courses: courses),
    );
  }
}
