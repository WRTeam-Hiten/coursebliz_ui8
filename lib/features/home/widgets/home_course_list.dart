// ────────────────────────────────────────────────────────────────
// HomeCourseList
// Course cards (thumbnail, rating/duration/students, price, like + Enroll
// Now) — one column on phones, two on tablets. Shared by Home's course
// section, the category course listing and Explore. `opensDetails` makes the
// whole card open the course's Course Details (Explore's); the buttons inside
// still take their own taps.
// ────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_card.dart';
import 'home_course_buttons.dart';
import 'home_course_stats_row.dart';
import 'home_price_row.dart';
import 'home_thumbnail.dart';

class HomeCourseList extends StatelessWidget {
  const HomeCourseList({
    super.key,
    required this.courses,
    this.opensDetails = false,
  });

  final List<HomeCourse> courses;
  final bool opensDetails;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
            constraints.maxWidth >= HomeConstants.courseTwoColumnMinWidth
            ? HomeConstants.courseTwoColumns
            : 1;
        final itemWidth =
            (constraints.maxWidth - ThemeConstants.spacing12 * (columns - 1)) /
            columns;

        return Wrap(
          spacing: ThemeConstants.spacing12,
          runSpacing: ThemeConstants.spacing12,
          children: [
            for (final course in courses)
              SizedBox(
                width: itemWidth,
                child: _CourseCard(course: course, opensDetails: opensDetails),
              ),
          ],
        );
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course, required this.opensDetails});

  final HomeCourse course;
  final bool opensDetails;

  @override
  Widget build(BuildContext context) {
    // The thumbnail keeps Figma's 140 (and so the card its 164 height) down to
    // a 366 phone, where the text column has narrowed to the least that still
    // sets a title on two lines. Only a phone narrower than that takes the
    // difference out of the thumbnail instead.
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageSize =
            (constraints.maxWidth -
                    2 * ThemeConstants.spacing12 -
                    ThemeConstants.spacing12 -
                    HomeConstants.courseTextColumnMinWidth)
                .clamp(
                  HomeConstants.courseThumbMinSize,
                  HomeConstants.courseThumbSize,
                );

        return HomeCard(
          onTap: opensDetails
              ? () => Get.toNamed(AppRoutes.courseDetails, arguments: course)
              : null,
          child: Row(
            spacing: ThemeConstants.spacing12,
            children: [
              HomeThumbnail(asset: course.imageAsset, size: imageSize),
              Expanded(child: _CourseInfo(course: course)),
            ],
          ),
        );
      },
    );
  }
}

class _CourseInfo extends StatelessWidget {
  const _CourseInfo({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: ThemeConstants.spacing8,
          children: [
            Text(
              course.title,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            HomeCourseStatsRow(course: course),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
