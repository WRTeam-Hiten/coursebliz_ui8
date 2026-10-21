// ────────────────────────────────────────────────────────────────
// CheckoutCourseCard
// The course being bought: square thumbnail, title, rating / duration /
// students and the price pair, on a white radius-16 card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_course_stats_row.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class CheckoutCourseCard extends StatelessWidget {
  const CheckoutCourseCard({required this.course, super.key});

  final Course course;

  // Figma's square thumbnail stretches to the card's 90px content height.
  static const double _thumbSize = 90;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          AppThumbnail(
            asset: course.imageAsset,
            size: _thumbSize,
          ),
          Expanded(
            child: Column(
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
                AppPriceRow(
                  price: course.price,
                  originalPrice: course.originalPrice,
                  priceStyle: textTheme.bodyMedium,
                  originalPriceStyle: textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
