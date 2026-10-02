// ────────────────────────────────────────────────────────────────
// HomeRecommendedSection
// Tinted panel: "Recommended for you" heading > a horizontal strip of tall
// course cards (image, stats, title, price, like + Enroll Now) that scrolls
// edge to edge. A card opens that course's Course Details.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_card.dart';
import 'home_course_buttons.dart';
import 'home_course_stats_row.dart';
import 'home_horizontal_strip.dart';
import 'home_price_row.dart';
import 'home_section.dart';
import 'home_thumbnail.dart';

class HomeRecommendedSection extends StatelessWidget {
  const HomeRecommendedSection({super.key, required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.primaryFixed,
      title: LabelKeys.homeRecommendedHeading.tr,
      fullBleedChild: true,
      child: HomeHorizontalStrip(
        // Figma stretches every card to the tallest, so a one-line title
        // still gets its price and buttons at the bottom.
        equalHeight: true,
        children: [
          for (final course in courses) _RecommendedCard(course: course),
        ],
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: HomeConstants.recommendedCardWidth,
      child: HomeCard(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing14),
        onTap: () => Get.toNamed(AppRoutes.courseDetails, arguments: course),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            HomeThumbnail(
              asset: course.imageAsset,
              size: HomeConstants.recommendedImageSize,
              bordered: true,
              radius: ThemeConstants.radius14,
            ),
            Expanded(child: _RecommendedDetails(course: course)),
          ],
        ),
      ),
    );
  }
}

class _RecommendedDetails extends StatelessWidget {
  const _RecommendedDetails({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing8,
            children: [
              HomeCourseStatsRow(course: course),
              Text(
                course.title,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing8,
          children: [
            HomePriceRow(
              price: course.price,
              originalPrice: course.originalPrice,
              priceStyle: textTheme.bodyMedium,
              originalPriceStyle: textTheme.bodySmall,
            ),
            HomeCourseButtons(course: course),
          ],
        ),
      ],
    );
  }
}
