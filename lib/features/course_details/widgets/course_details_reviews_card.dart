// ────────────────────────────────────────────────────────────────
// CourseDetailsReviewsCard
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
import 'package:get/get.dart';

import '../../../commons/widgets/swipe_pager.dart';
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

// The outlined panel: a review above its row of page dots. The reviews slide
// edge to edge inside the outline, which is drawn over them. The first review
// sets the panel's size and every other review follows it: one that is longer
// is cut short with an ellipsis after the lines the first one takes, so the
// panel keeps one height whichever review is in view. "View All Reviews" has
// them in full.
class _ReviewPreview extends StatelessWidget {
  const _ReviewPreview({required this.reviews});

  final List<CourseDetailsReview> reviews;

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
    final radius = BorderRadius.circular(ThemeConstants.radius16);

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: context.appColorExtension.outlineDim),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final commentLines = _firstCommentLines(
              context,
              constraints.maxWidth - 2 * ThemeConstants.spacing16,
            );

            return SwipePager(
              pages: [
                for (final review in reviews)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: ThemeConstants.spacing16,
                      top: ThemeConstants.spacing16,
                      end: ThemeConstants.spacing16,
                    ),
                    child: CourseDetailsReviewTile(
                      review: review,
                      ageColor: Theme.of(context).colorScheme.primary,
                      spacing: ThemeConstants.spacing12,
                      commentMaxLines: commentLines,
                    ),
                  ),
              ],
              indicatorBuilder: (context, position) => Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: ThemeConstants.spacing16,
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
      spacing: ThemeConstants.spacing6,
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
        )!.withValues(alpha: CourseDetailsConstants.dotAlpha),
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
      child: SizedBox(
        width: lerpDouble(
          CourseDetailsConstants.dotIdleWidth,
          CourseDetailsConstants.dotActiveWidth,
          amount,
        ),
        height: CourseDetailsConstants.dotHeight,
      ),
    );
  }
}
