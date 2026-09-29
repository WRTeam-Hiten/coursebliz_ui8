// ────────────────────────────────────────────────────────────────
// CheckoutCourseCard
// The course being bought: square thumbnail, title, rating / duration /
// students and the price pair, on a white radius-16 card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_course_stats_row.dart';
import '../../home/widgets/home_price_row.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/checkout_constants.dart';

class CheckoutCourseCard extends StatelessWidget {
  const CheckoutCourseCard({super.key, required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return HomeCard(
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          HomeThumbnail(
            asset: course.imageAsset,
            size: CheckoutConstants.courseThumbSize,
          ),
          Expanded(
            child: Column(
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
                HomePriceRow(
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
