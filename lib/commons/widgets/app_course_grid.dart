// ────────────────────────────────────────────────────────────────
// AppCourseGrid
// Course cards (thumbnail, rating/duration/students, price, like + Enroll
// Now) — one column on phones, two on tablets. Shared by Home's course
// section, the category course listing, Explore, Favorites and an instructor's
// courses. The whole card opens the course's Course Details; the buttons
// inside still take their own taps.
// ────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_course_buttons.dart';
import 'package:foxora/commons/widgets/app_course_stats_row.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The course list cards, one column on phones and two on wide screens.
class AppCourseGrid extends StatelessWidget {
  /// Lays out a card per course.
  const AppCourseGrid({required this.courses, super.key});

  /// The courses to show.
  final List<Course> courses;

  static const double _textColumnMinWidth = 158;
  static const double _thumbMinSize = 64;
  static const double _thumbSize = 140;
  static const double _twoColumnMinWidth = 600;
  static const int _twoColumns = 2;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= AppCourseGrid._twoColumnMinWidth
            ? AppCourseGrid._twoColumns
            : 1;
        final itemWidth =
            (constraints.maxWidth - AppSpacing.s3 * (columns - 1)) / columns;

        return Wrap(
          spacing: AppSpacing.s3,
          runSpacing: AppSpacing.s3,
          children: [
            for (final course in courses)
              SizedBox(
                width: itemWidth,
                child: _CourseCard(course: course),
              ),
          ],
        );
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});

  final Course course;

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
                    2 * AppSpacing.s3 -
                    AppSpacing.s3 -
                    AppCourseGrid._textColumnMinWidth)
                .clamp(
                  AppCourseGrid._thumbMinSize,
                  AppCourseGrid._thumbSize,
                );

        return AppCard(
          onTap: () => AppNavigator.openCourseDetails(course),
          child: Row(
            spacing: AppSpacing.s3,
            children: [
              AppThumbnail(asset: course.imageAsset, size: imageSize),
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

  final Course course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.s2,
          children: [
            Text(
              course.title,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            AppCourseStatsRow(course: course),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.s2,
          children: [
            AppPriceRow(
              price: course.price,
              originalPrice: course.originalPrice,
              priceStyle: textTheme.bodyMedium,
              originalPriceStyle: textTheme.bodySmall,
            ),
            AppCourseButtons(course: course),
          ],
        ),
      ],
    );
  }
}
