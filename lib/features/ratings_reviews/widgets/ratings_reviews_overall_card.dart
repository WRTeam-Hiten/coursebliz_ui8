// ────────────────────────────────────────────────────────────────
// RatingsReviewsOverallCard
// Figma's "Overall Rating" card: the heading above the average score and the
// per-star breakdown bars.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_card.dart';
import '../../course_details/widgets/course_details_rating_summary.dart';
import '../models/ratings_reviews_content.dart';

class RatingsReviewsOverallCard extends StatelessWidget {
  const RatingsReviewsOverallCard({super.key, required this.content});

  final RatingsReviewsContent content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CourseDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          Text(
            LabelKeys.ratingsReviewsOverallRating.tr,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          CourseDetailsRatingSummary(
            rating: content.rating,
            reviewsCount: content.reviewsCount,
            bars: content.ratingBars,
          ),
        ],
      ),
    );
  }
}
