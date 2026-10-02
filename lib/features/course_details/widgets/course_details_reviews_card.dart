// ────────────────────────────────────────────────────────────────
// CourseDetailsReviewsCard
// Figma's "Rating & Reviews" card: the heading, the average score beside the
// per-star breakdown, a bordered preview of a review with its page dots (the
// first review, static as in Figma), and "View All Reviews", which takes a tap
// only where `onViewAll` is given. Shared by Course Details (display-only) and
// the Instructor Details About tab, which opens the Ratings & Reviews screen.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_text_action.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details_rating_bar.dart';
import '../models/course_details_review.dart';
import 'course_details_card.dart';
import 'course_details_rating_summary.dart';
import 'course_details_review_tile.dart';

class CourseDetailsReviewsCard extends StatelessWidget {
  const CourseDetailsReviewsCard({
    super.key,
    required this.rating,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
    this.onViewAll,
  });

  final double rating;
  final int reviewsCount;
  final List<CourseDetailsRatingBar> ratingBars;
  final List<CourseDetailsReview> reviews;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return CourseDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Text(
            LabelKeys.courseDetailsReviewsHeading.tr,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          CourseDetailsRatingSummary(
            rating: rating,
            reviewsCount: reviewsCount,
            bars: ratingBars,
          ),
          _ReviewPreview(reviews: reviews),
          HomeTextAction(
            label: LabelKeys.courseDetailsViewAllReviews.tr,
            icon: AssetsConstants.homeArrowRight,
            onTap: onViewAll,
          ),
        ],
      ),
    );
  }
}

// The outlined panel: one review above its row of page dots.
class _ReviewPreview extends StatelessWidget {
  const _ReviewPreview({required this.reviews});

  final List<CourseDetailsReview> reviews;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
        border: Border.all(color: context.appColorExtension.outlineDim),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing16,
          children: [
            CourseDetailsReviewTile(
              review: reviews.first,
              ageColor: Theme.of(context).colorScheme.primary,
              spacing: ThemeConstants.spacing12,
            ),
            _Dots(count: reviews.length),
          ],
        ),
      ),
    );
  }
}

// Figma's pager under the review: the first dot wide and dark, the rest small
// and light. Static — Figma shows no other pages to jump to.
class _Dots extends StatelessWidget {
  const _Dots({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final active = colorScheme.onSurface.withValues(
      alpha: CourseDetailsConstants.dotAlpha,
    );
    final idle = colorScheme.surfaceContainer.withValues(
      alpha: CourseDetailsConstants.dotAlpha,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: ThemeConstants.spacing6,
      children: [
        for (var i = 0; i < count; i++)
          DecoratedBox(
            decoration: BoxDecoration(
              color: i == 0 ? active : idle,
              borderRadius: BorderRadius.circular(ThemeConstants.radius16),
            ),
            child: SizedBox(
              width: i == 0
                  ? CourseDetailsConstants.dotActiveWidth
                  : CourseDetailsConstants.dotIdleWidth,
              height: CourseDetailsConstants.dotHeight,
            ),
          ),
      ],
    );
  }
}
