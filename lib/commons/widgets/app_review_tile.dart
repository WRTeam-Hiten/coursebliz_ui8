// ────────────────────────────────────────────────────────────────
// AppReviewTile
// One review: avatar, name, how long ago, star score, then the comment.
// Shared by the Course Details preview and the Ratings & Reviews list, which
// differ only in the color of the "ago" label and the gap above the comment.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/review.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// One review: avatar, name, age, stars and comment.
class AppReviewTile extends StatelessWidget {
  /// Shows [review].
  const AppReviewTile({
    required this.review,
    required this.ageColor,
    required this.spacing,
    super.key,
    this.commentMaxLines,
  });

  /// The review to show.
  final Review review;

  /// The color of the "N days ago" label.
  final Color ageColor;

  /// Gap between the avatar row and the comment.
  final double spacing;

  /// Cuts the comment short with an ellipsis after this many lines, so a long
  /// one fits the room of a short one; null shows all of it.
  final int? commentMaxLines;

  // 9 -> "9 Day’s ago", 30 -> "1 Month ago".
  String _ageLabel() {
    final daysAgo = review.daysAgo;
    if (daysAgo < AppReviewTile._daysPerMonth) {
      return AppStrings.courseDetailsDaysAgo.trParams({'count': '$daysAgo'});
    }
    return AppStrings.courseDetailsMonthsAgo.trParams({
      'count': '${daysAgo ~/ AppReviewTile._daysPerMonth}',
    });
  }

  static const int _daysPerMonth = 30;
  static const double _avatarSize = 33;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: spacing,
      children: [
        Row(
          spacing: AppSpacing.s3,
          children: [
            ClipOval(
              child: AppImage(
                review.avatarAsset,
                width: AppReviewTile._avatarSize,
                height: AppReviewTile._avatarSize,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sHalf,
                children: [
                  Row(
                    spacing: AppSpacing.s2Half,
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
                        _ageLabel(),
                        style: textTheme.labelSmall?.copyWith(color: ageColor),
                      ),
                    ],
                  ),
                  Row(
                    spacing: AppSpacing.s1,
                    children: [
                      const AppIcon(
                        AppAssets.homeStar,
                        size: AppIconSize.s16,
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
          maxLines: commentMaxLines,
          overflow: commentMaxLines == null ? null : TextOverflow.ellipsis,
          style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
        ),
      ],
    );
  }
}
