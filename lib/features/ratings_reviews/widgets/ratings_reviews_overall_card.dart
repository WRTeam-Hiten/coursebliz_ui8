// ────────────────────────────────────────────────────────────────
// RatingsReviewsOverallCard
// Figma's "Overall Rating" card: the heading above the average score and the
// per-star breakdown bars.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_rating_summary.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/ratings_reviews/models/ratings_reviews_content.dart';
import 'package:get/get.dart';

class RatingsReviewsOverallCard extends StatelessWidget {
  const RatingsReviewsOverallCard({required this.content, super.key});

  final RatingsReviewsContent content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          Text(
            AppStrings.ratingsReviewsOverallRating.tr,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          AppRatingSummary(
            rating: content.rating,
            reviewsCount: content.reviewsCount,
            bars: content.ratingBars,
          ),
        ],
      ),
    );
  }
}
