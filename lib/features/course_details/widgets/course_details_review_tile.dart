// ────────────────────────────────────────────────────────────────
// CourseDetailsReviewTile
// One review: avatar, name, how long ago, star score, then the comment.
// Shared by the Course Details preview and the Ratings & Reviews list, which
// differ only in the color of the "ago" label and the gap above the comment.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details_review.dart';

class CourseDetailsReviewTile extends StatelessWidget {
  const CourseDetailsReviewTile({
    super.key,
    required this.review,
    required this.ageColor,
    required this.spacing,
    this.commentMaxLines,
  });

  final CourseDetailsReview review;
  final Color ageColor;

  // Gap between the avatar row and the comment.
  final double spacing;

  // Cuts the comment short with an ellipsis after this many lines, so a long
  // one fits the room of a short one; null shows all of it.
  final int? commentMaxLines;

  // 9 -> "9 Day’s ago", 30 -> "1 Month ago".
  String _ageLabel() {
    final daysAgo = review.daysAgo;
    if (daysAgo < CourseDetailsConstants.daysPerMonth) {
      return LabelKeys.courseDetailsDaysAgo.trParams({'count': '$daysAgo'});
    }
    return LabelKeys.courseDetailsMonthsAgo.trParams({
      'count': '${daysAgo ~/ CourseDetailsConstants.daysPerMonth}',
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: spacing,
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
                        _ageLabel(),
                        style: textTheme.labelSmall?.copyWith(color: ageColor),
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
          maxLines: commentMaxLines,
          overflow: commentMaxLines == null ? null : TextOverflow.ellipsis,
          style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
        ),
      ],
    );
  }
}
