// ────────────────────────────────────────────────────────────────
// AppCourseStrip
// A horizontal strip of tall course cards (image, stats, title, price, like +
// Enroll Now) that scrolls edge to edge. A card opens that course's Course
// Details. Shared by Home's recommended section and the Explore screen's
// "Most Recommended".
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_course_buttons.dart';
import 'package:foxora/commons/widgets/app_course_stats_row.dart';
import 'package:foxora/commons/widgets/app_horizontal_strip.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A horizontally scrolling strip of recommended course cards.
class AppCourseStrip extends StatelessWidget {
  /// A card per course in a strip.
  const AppCourseStrip({required this.courses, super.key});

  /// The courses to show.
  final List<Course> courses;

  static const double _cardWidth = 218;
  static const double _imageSize = _cardWidth - 2 * AppSpacing.s3Half;

  @override
  Widget build(BuildContext context) {
    return AppHorizontalStrip(
      // Figma stretches every card to the tallest, so a one-line title
      // still gets its price and buttons at the bottom.
      equalHeight: true,
      children: [
        for (final course in courses) _RecommendedCard(course: course),
      ],
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppCourseStrip._cardWidth,
      child: AppCard(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s3Half),
        onTap: () => AppNavigator.openCourseDetails(course),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            AppThumbnail.bordered(
              asset: course.imageAsset,
              size: AppCourseStrip._imageSize,
              radius: AppRadius.mdPlus,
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

  final Course course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s2,
            children: [
              AppCourseStatsRow(course: course),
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
