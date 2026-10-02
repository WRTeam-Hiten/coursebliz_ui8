// ────────────────────────────────────────────────────────────────
// CourseDetailsReviewsCard
// Figma's "Rating & Reviews" card: the heading, the average score beside the
// per-star breakdown, a bordered preview of a review with its page dots (the
// first review, static as in Figma), and "View All Reviews".
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_text_action.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details.dart';
import '../models/course_details_rating_bar.dart';
import '../models/course_details_review.dart';
import 'course_details_card.dart';

class CourseDetailsReviewsCard extends StatelessWidget {
  const CourseDetailsReviewsCard({super.key, required this.details});

  final CourseDetails details;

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
          _RatingSummary(
            rating: details.rating,
            reviewsCount: details.reviewsCount,
            bars: details.ratingBars,
          ),
          _ReviewPreview(reviews: details.reviews),
          HomeTextAction(
            label: LabelKeys.courseDetailsViewAllReviews.tr,
            icon: AssetsConstants.homeArrowRight,
          ),
        ],
      ),
    );
  }
}

// The score panel and the five bars, side by side at the bars' height.
class _RatingSummary extends StatelessWidget {
  const _RatingSummary({
    required this.rating,
    required this.reviewsCount,
    required this.bars,
  });

  final double rating;
  final int reviewsCount;
  final List<CourseDetailsRatingBar> bars;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Expanded(
            child: _Score(rating: rating, reviewsCount: reviewsCount),
          ),
          Expanded(
            child: Column(
              spacing: ThemeConstants.spacing4,
              children: [for (final bar in bars) _BarRow(bar: bar)],
            ),
          ),
        ],
      ),
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.rating, required this.reviewsCount});

  final double rating;
  final int reviewsCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final warning = context.appColorExtension;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: warning.warningContainer,
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
          vertical: ThemeConstants.spacing14,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: ThemeConstants.spacing6,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: ThemeConstants.spacing6,
              children: [
                const HomeSvgIcon(
                  AssetsConstants.courseDetailsRatingStar,
                  size: CourseDetailsConstants.ratingStarSize,
                ),
                Text(
                  NumberFormatters.rating(rating),
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            Text(
              LabelKeys.courseDetailsReviewsCount.trParams({
                'count': NumberFormatters.grouped(reviewsCount),
              }),
              style: textTheme.labelSmall?.copyWith(
                color: warning.warning,
                decoration: TextDecoration.underline,
                decorationColor: warning.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// "5 ▬▬▬▬ 90%".
class _BarRow extends StatelessWidget {
  const _BarRow({required this.bar});

  final CourseDetailsRatingBar bar;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final warning = context.appColorExtension;

    return Row(
      spacing: ThemeConstants.spacing6,
      children: [
        Text(
          '${bar.stars}',
          style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
        ),
        Expanded(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: warning.warningContainer,
              borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
            ),
            child: SizedBox(
              height: CourseDetailsConstants.ratingBarHeight,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: bar.fill,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: warning.warning,
                      borderRadius: BorderRadius.circular(
                        ThemeConstants.radiusPill,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Text(
          NumberFormatters.percent(bar.percent),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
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
            _Review(review: reviews.first),
            _Dots(count: reviews.length),
          ],
        ),
      ),
    );
  }
}

class _Review extends StatelessWidget {
  const _Review({required this.review});

  final CourseDetailsReview review;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing12,
      children: [
        Row(
          spacing: ThemeConstants.spacing12,
          children: [
            ClipOval(
              child: Image.asset(
                review.avatarAsset,
                width: CourseDetailsConstants.reviewerAvatarSize,
                height: CourseDetailsConstants.reviewerAvatarSize,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: ThemeConstants.spacing2,
                children: [
                  Row(
                    spacing: ThemeConstants.spacing10,
                    children: [
                      Expanded(
                        child: Text(
                          review.reviewerName,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                      Text(
                        LabelKeys.courseDetailsDaysAgo.trParams({
                          'count': '${review.daysAgo}',
                        }),
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: ThemeConstants.spacing4,
                    children: [
                      const HomeSvgIcon(
                        AssetsConstants.homeStar,
                        size: ThemeConstants.iconSize16,
                      ),
                      Text(
                        '${review.rating}',
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Text(
          review.comment,
          style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
        ),
      ],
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
