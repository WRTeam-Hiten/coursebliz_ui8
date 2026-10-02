// ────────────────────────────────────────────────────────────────
// RatingCountRow
// Figma's "Rating Container": 18px star + score | divider | rating count
// ("1.2k+"), shared by the Course Details summary card and the Instructor
// Details quick-info card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/assets_constants.dart';
import '../../core/constants/label_keys.dart';
import '../../core/constants/theme_constants.dart';
import '../../features/home/widgets/home_svg_icon.dart';
import '../../utils/number_formatters.dart';

class RatingCountRow extends StatelessWidget {
  const RatingCountRow({
    super.key,
    required this.rating,
    required this.ratingsCount,
  });

  final double rating;
  final int ratingsCount;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    );

    return IntrinsicHeight(
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          Row(
            spacing: ThemeConstants.spacing6,
            children: [
              const HomeSvgIcon(
                AssetsConstants.allInstructorsStar,
                size: ThemeConstants.iconSize18,
              ),
              Text(NumberFormatters.rating(rating), style: style),
            ],
          ),
          const VerticalDivider(
            width: ThemeConstants.dividerThickness,
            thickness: ThemeConstants.dividerThickness,
          ),
          Text(
            LabelKeys.courseDetailsCountPlus.trParams({
              'count': NumberFormatters.compactCount(ratingsCount),
            }),
            style: style,
          ),
        ],
      ),
    );
  }
}
