// ────────────────────────────────────────────────────────────────
// RatingsReviewsListCard
// Figma's "Rating & Reviews" card: the heading, a divider, then every review
// with a divider between each.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/models/course_details_review.dart';
import '../../course_details/widgets/course_details_card.dart';
import '../../course_details/widgets/course_details_review_tile.dart';

class RatingsReviewsListCard extends StatelessWidget {
  const RatingsReviewsListCard({super.key, required this.reviews});

  final List<CourseDetailsReview> reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CourseDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Text(
            LabelKeys.ratingsReviewsListHeading.tr,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const Hairline(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing12,
            children: [
              for (var i = 0; i < reviews.length; i++) ...[
                if (i > 0) const Hairline(),
                CourseDetailsReviewTile(
                  review: reviews[i],
                  ageColor: theme.colorScheme.onSurfaceVariant,
                  spacing: ThemeConstants.spacing8,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
