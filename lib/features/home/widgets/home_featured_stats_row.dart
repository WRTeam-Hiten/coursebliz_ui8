// ────────────────────────────────────────────────────────────────
// HomeFeaturedStatsRow
// Rating | duration | students, separated by hairline dividers.
//
// Figma lays the row out with fixed 12/11/12 gaps between its three groups,
// which barely fit its 328-wide card; the card narrows on phones narrower
// than Figma's 390 canvas. So the icons, divider and labels are measured and
// whatever width is left is spent on the three gaps, scaled down together
// (floored at a legible minimum), so the student count always has room.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';

class HomeFeaturedStatsRow extends StatelessWidget {
  const HomeFeaturedStatsRow({
    required this.rating,
    required this.duration,
    required this.students,
    required this.statStyle,
    required this.ratingColor,
    super.key,
  });

  final String rating;
  final String duration;
  final String students;
  final TextStyle? statStyle;
  final Color ratingColor;

  // 3 icons + the divider + the three tight icon-to-text gaps.
  static const double _fixedWidth =
      3 * AppIconSize.s16 + AppStroke.thin + 3 * AppSpacing.s1;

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

        // Kept as one line of figures: when even the smallest gaps leave too
        // little room (a very narrow card), the row scales down as a whole.
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            children: [
              AppIconLabel(
                icon: AppAssets.homeStar,
                label: rating,
                style: ratingStyle,
              ),
              SizedBox(width: gaps[0]),
              const SizedBox(
                height: AppIconSize.s16,
                child: VerticalDivider(
                  width: AppStroke.thin,
                  thickness: AppStroke.thin,
                ),
              ),
              SizedBox(width: gaps[1]),
              AppIconLabel(
                icon: AppAssets.homeTimer,
                label: duration,
                style: statStyle,
              ),
              SizedBox(width: gaps[2]),
              AppIconLabel(
                icon: AppAssets.homeUsers,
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
