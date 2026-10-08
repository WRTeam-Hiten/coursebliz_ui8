// ────────────────────────────────────────────────────────────────
// CourseDetailsRatingSummary
// The average score panel beside the per-star breakdown bars. Shared by the
// Course Details "Rating & Reviews" card and the Ratings & Reviews screen's
// "Overall Rating" card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_fill.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details_rating_bar.dart';

// The score panel and the five bars, side by side at the bars' height.
class CourseDetailsRatingSummary extends StatelessWidget {
  const CourseDetailsRatingSummary({
    super.key,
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

    // The bar fills from empty and its percentage counts up with it. The
    // percentage keeps the room its final figure needs, so the bar's length
    // does not change as the digits do.
    final percentStyle = textTheme.labelSmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return SpringFill(
      builder: (context, fill) => Row(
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
                    widthFactor: (bar.fill * fill).clamp(0.0, 1.0),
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
