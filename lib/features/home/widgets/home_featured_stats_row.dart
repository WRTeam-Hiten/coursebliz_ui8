// ────────────────────────────────────────────────────────────────
// HomeFeaturedStatsRow
// Rating | duration | students, separated by hairline dividers.
//
// Figma lays the row out with fixed 12/11/12 gaps between its three groups
// and it barely fits within the card's own 328-wide Figma canvas. Once the
// card is narrowed to keep the next card peeking in on a phone narrower
// than Figma's 390 canvas, those fixed gaps leave no room for the trailing
// student count, which rendered as blank space. So this measures the
// icons/divider/text that can't shrink, then spends whatever's left on the
// three gaps (scaled down together, floored at a legible minimum) so the
// student count always has room to render.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_icon_label.dart';

class HomeFeaturedStatsRow extends StatelessWidget {
  const HomeFeaturedStatsRow({
    super.key,
    required this.rating,
    required this.duration,
    required this.students,
    required this.statStyle,
    required this.ratingColor,
  });

  final String rating;
  final String duration;
  final String students;
  final TextStyle? statStyle;
  final Color ratingColor;

  // 3 icons + the divider + the three tight icon-to-text gaps.
  static const double _fixedWidth =
      3 * ThemeConstants.iconSize16 +
      ThemeConstants.dividerThickness +
      3 * ThemeConstants.spacing4;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ratingStyle = statStyle?.copyWith(color: ratingColor);
        final textScaler = MediaQuery.textScalerOf(context);
        final direction = Directionality.of(context);
        double measure(String text, TextStyle? style) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: direction,
            textScaler: textScaler,
          )..layout();
          final width = painter.width;
          painter.dispose();
          return width;
        }

        final contentWidth =
            _fixedWidth +
            measure(rating, ratingStyle) +
            measure(duration, statStyle) +
            measure(students, statStyle);
        final figmaGapTotal = HomeConstants.featuredStatGaps.reduce(
          (a, b) => a + b,
        );
        final gapBudget = (constraints.maxWidth - contentWidth).clamp(
          HomeConstants.featuredStatMinGapTotal,
          figmaGapTotal,
        );
        final scale = gapBudget / figmaGapTotal;
        final gaps = [
          for (final g in HomeConstants.featuredStatGaps) g * scale,
        ];

        // Even with the gaps at their minimum a very narrow card can't fit the
        // three groups, so the row shrinks as a whole instead of overflowing.
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            children: [
              HomeIconLabel(
                icon: AssetsConstants.homeStar,
                label: rating,
                style: ratingStyle,
              ),
              SizedBox(width: gaps[0]),
              const SizedBox(
                height: ThemeConstants.iconSize16,
                child: VerticalDivider(
                  width: ThemeConstants.dividerThickness,
                  thickness: ThemeConstants.dividerThickness,
                ),
              ),
              SizedBox(width: gaps[1]),
              HomeIconLabel(
                icon: AssetsConstants.homeTimer,
                label: duration,
                style: statStyle,
              ),
              SizedBox(width: gaps[2]),
              HomeIconLabel(
                icon: AssetsConstants.homeUsers,
                label: students,
                style: statStyle,
              ),
            ],
          ),
        );
      },
    );
  }
}
