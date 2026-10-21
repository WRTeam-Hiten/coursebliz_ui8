// ────────────────────────────────────────────────────────────────
// AppReviewsCard
// Figma's "Rating & Reviews" card: the heading, the average score beside the
// per-star breakdown, a bordered preview of a review with its page dots (the
// first review at rest, as in Figma; a swipe slides to the next review, which
// is cut to the first one's size, and the dots follow it), and "View All Reviews", which takes a tap only where
// `onViewAll` is given. Shared by Course Details and the Instructor Details
// About tab, which both open the Ratings & Reviews screen with it.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_rating_summary.dart';
import 'package:foxora/commons/widgets/app_review_tile.dart';
import 'package:foxora/commons/widgets/app_swipe_pager.dart';
import 'package:foxora/commons/widgets/app_text_action.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// The reviews card: summary, swipeable reviews with page dots and a View All action.
class AppReviewsCard extends StatelessWidget {
  /// Shows the rating summary and [reviews].
  const AppReviewsCard({
    required this.rating,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
    super.key,
    this.onViewAll,
  });

  /// The average rating.
  final double rating;

  /// How many reviews it averages.
  final int reviewsCount;

  /// The share of ratings per star count, five stars first.
  final List<RatingBar> ratingBars;

  /// The reviews to swipe through.
  final List<Review> reviews;

  /// Called by View All.
  final VoidCallback? onViewAll;

  static const double _dotActiveWidth = 24;
  static const double _dotAlpha = 0.8;
  static const double _dotHeight = 6;
  static const double _dotIdleWidth = 6;

  @override
  Widget build(BuildContext context) {
    return AppDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Text(
            AppStrings.courseDetailsReviewsHeading.tr,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          AppRatingSummary(
            rating: rating,
            reviewsCount: reviewsCount,
            bars: ratingBars,
          ),
          _ReviewPreview(reviews: reviews),
          AppTextAction(
            label: AppStrings.courseDetailsViewAllReviews.tr,
            icon: AppAssets.homeArrowRight,
            onTap: onViewAll,
          ),
        ],
      ),
    );
  }
}

// The outlined panel: a review above its row of page dots. The reviews slide
// edge to edge inside the outline, which is drawn over them. The first review
// sets the panel's size and every other review follows it: one that is longer
// is cut short with an ellipsis after the lines the first one takes, so the
// panel keeps one height whichever review is in view. "View All Reviews" has
// them in full.
class _ReviewPreview extends StatelessWidget {
  const _ReviewPreview({required this.reviews});

  final List<Review> reviews;

  // How many lines the first review's comment takes at this width and text
  // size: the same words, style and scale the tile lays it out with.
  int _firstCommentLines(BuildContext context, double width) {
    final style = DefaultTextStyle.of(
      context,
    ).style.merge(Theme.of(context).textTheme.bodyMedium);
    final painter = TextPainter(
      text: TextSpan(text: reviews.first.comment, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: width);
    final lines = painter.computeLineMetrics().length;
    painter.dispose();
    return math.max(1, lines);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: context.appColors.outlineDim),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final commentLines = _firstCommentLines(
              context,
              constraints.maxWidth - 2 * AppSpacing.s4,
            );

            return AppSwipePager(
              pages: [
                for (final review in reviews)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: AppSpacing.s4,
                      top: AppSpacing.s4,
                      end: AppSpacing.s4,
                    ),
                    child: AppReviewTile(
                      review: review,
                      ageColor: Theme.of(context).colorScheme.primary,
                      spacing: AppSpacing.s3,
                      commentMaxLines: commentLines,
                    ),
                  ),
              ],
              indicatorBuilder: (context, position) => Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: AppSpacing.s4,
                ),
                child: _Dots(count: reviews.length, position: position),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Figma's pager under the review: the dot of the review in view wide and dark,
// the rest small and light. Each dot stretches to its wide form as the swipe's
// [position] (in reviews) comes up to its review and shrinks as it leaves, so
// the dots follow the finger from the first pixel.
class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.position});

  final int count;
  final double position;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.s1Half,
      children: [
        for (var i = 0; i < count; i++)
          _Dot(
            amount: 1 - (position - i).abs().clamp(0.0, 1.0),
            active: colorScheme.onSurface,
            idle: colorScheme.surfaceContainer,
          ),
      ],
    );
  }
}

// [amount] is 1 for the review in view and 0 for one a whole review away.
class _Dot extends StatelessWidget {
  const _Dot({required this.amount, required this.active, required this.idle});

  final double amount;
  final Color active;
  final Color idle;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Color.lerp(
          idle,
          active,
          amount,
        )!.withValues(alpha: AppReviewsCard._dotAlpha),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: SizedBox(
        width: lerpDouble(
          AppReviewsCard._dotIdleWidth,
          AppReviewsCard._dotActiveWidth,
          amount,
        ),
        height: AppReviewsCard._dotHeight,
      ),
    );
  }
}
