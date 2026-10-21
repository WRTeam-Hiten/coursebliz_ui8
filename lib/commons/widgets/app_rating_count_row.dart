// ────────────────────────────────────────────────────────────────
// AppRatingCountRow
// Figma's "Rating Container": 18px star + score | divider | rating count
// ("1.2k+"), shared by the Course Details summary card and the Instructor
// Details quick-info card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

/// A star, the rating and the number of ratings in one row.
class AppRatingCountRow extends StatelessWidget {
  /// Shows [rating] and [ratingsCount].
  const AppRatingCountRow({
    required this.rating,
    required this.ratingsCount,
    super.key,
  });

  /// The average rating.
  final double rating;

  /// How many ratings it averages.
  final int ratingsCount;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    );

    return IntrinsicHeight(
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Row(
            spacing: AppSpacing.s1Half,
            children: [
              const AppIcon(
                AppAssets.allInstructorsStar,
                size: AppIconSize.s18,
              ),
              Text(NumberFormatters.rating(rating), style: style),
            ],
          ),
          const VerticalDivider(
            width: AppStroke.thin,
            thickness: AppStroke.thin,
          ),
          Text(
            AppStrings.courseDetailsCountPlus.trParams({
              'count': NumberFormatters.compactCount(ratingsCount),
            }),
            style: style,
          ),
        ],
      ),
    );
  }
}
