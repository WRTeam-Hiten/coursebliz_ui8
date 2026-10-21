// ────────────────────────────────────────────────────────────────
// RatingsReviewsListCard
// Figma's "Rating & Reviews" card: the heading, a divider, then every review
// with a divider between each.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_review_tile.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/review.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class RatingsReviewsListCard extends StatelessWidget {
  const RatingsReviewsListCard({required this.reviews, super.key});

  final List<Review> reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Text(
            AppStrings.ratingsReviewsListHeading.tr,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const AppHairline(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s3,
            children: [
              for (var i = 0; i < reviews.length; i++) ...[
                if (i > 0) const AppHairline(),
                AppReviewTile(
                  review: reviews[i],
                  ageColor: theme.colorScheme.onSurfaceVariant,
                  spacing: AppSpacing.s2,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
