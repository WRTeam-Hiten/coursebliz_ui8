// ────────────────────────────────────────────────────────────────
// AppRatingSummary
// The average score panel beside the per-star breakdown bars. Shared by the
// Course Details "Rating & Reviews" card and the Ratings & Reviews screen's
// "Overall Rating" card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_fill.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

// The score panel and the five bars, side by side at the bars' height.
/// The big average rating beside a bar per star count.
class AppRatingSummary extends StatelessWidget {
  /// Shows [rating], [reviewsCount] and [bars].
  const AppRatingSummary({
    required this.rating,
    required this.reviewsCount,
    required this.bars,
    super.key,
  });

  /// The average rating.
  final double rating;

  /// How many reviews it averages.
  final int reviewsCount;

  /// The share of ratings per star count, five stars first.
  final List<RatingBar> bars;

  static const double _barHeight = 5;
  static const double _starSize = 24;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Expanded(
            child: _Score(rating: rating, reviewsCount: reviewsCount),
          ),
          Expanded(
            child: Column(
              spacing: AppSpacing.s1,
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
    final warning = context.appColors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: warning.warningContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3Half,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.s1Half,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s1Half,
              children: [
                const AppIcon(
                  AppAssets.courseDetailsRatingStar,
                  size: AppRatingSummary._starSize,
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
              AppStrings.courseDetailsReviewsCount.trParams({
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

  final RatingBar bar;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final warning = context.appColors;

    // The bar fills from empty and its percentage counts up with it. The
    // percentage keeps the room its final figure needs, so the bar's length
    // does not change as the digits do.
    final percentStyle = textTheme.labelSmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return AppSpringFill(
      builder: (context, fill) => Row(
        spacing: AppSpacing.s1Half,
        children: [
          Text(
            '${bar.stars}',
            style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
          ),
          Expanded(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: warning.warningContainer,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: SizedBox(
                height: AppRatingSummary._barHeight,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: (bar.fill * fill).clamp(0.0, 1.0),
                    heightFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: warning.warning,
                        borderRadius: BorderRadius.circular(
                          AppRadius.pill,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Stack(
            alignment: AlignmentDirectional.centerEnd,
            children: [
              Opacity(
                opacity: 0,
                child: Text(
                  NumberFormatters.percent(bar.percent),
                  style: percentStyle,
                ),
              ),
              Text(
                NumberFormatters.percent(
                  (bar.percent * fill).round().clamp(0, bar.percent),
                ),
                style: percentStyle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
