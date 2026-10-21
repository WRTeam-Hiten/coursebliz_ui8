// ────────────────────────────────────────────────────────────────
// MyCourseInfoCard
// Figma's "Course Card" on the Course Info tab: an outlined radius-16 card with
// the 90 square thumbnail beside the title, the duration / students line and,
// at the bottom, the rating with its review count and a "More" action. The
// whole card is a button that opens the Course Info page of the same course.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_rating_count_row.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_info.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class MyCourseInfoCard extends StatelessWidget {
  const MyCourseInfoCard({required this.info, super.key});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      borderColor: context.appColors.outlineDim,
      onTap: () => AppNavigator.openCourseInfo(info.details),
      child: Row(
        spacing: AppSpacing.s3Half,
        children: [
          AppThumbnail(
            asset: info.imageAsset,
            size: MyCourseConstants.infoCardContentHeight,
          ),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: MyCourseConstants.infoCardContentHeight,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s3,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s2,
                    children: [
                      Text(
                        info.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      _Stats(info: info),
                    ],
                  ),
                  _RatingRow(info: info),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Duration, then the students. Each keeps to one line and ends in an
// ellipsis when a small phone or larger text leaves no room.
class _Stats extends StatelessWidget {
  const _Stats({required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s2Half,
      children: [
        Flexible(
          child: _Stat(
            icon: AppAssets.homeTimer,
            label: AppStrings.homeDurationDays.trParams({
              'count': '${info.durationDays}',
            }),
          ),
        ),
        Flexible(
          child: _Stat(
            icon: AppAssets.homeUsers,
            label: NumberFormatters.compactCount(info.students),
          ),
        ),
      ],
    );
  }
}

// A 16 icon and a one-line label, 4 apart.
class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s1,
      children: [
        AppIcon(icon, size: AppIconSize.s16),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

// The rating and review count at the start, "More" at the end. When the
// column is too narrow for both, "More" wraps under the rating.
class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.s5,
        runSpacing: AppSpacing.s2,
        children: [
          // The rating row fills its width; this keeps it to its content.
          IntrinsicWidth(
            child: AppRatingCountRow(
              rating: info.rating,
              ratingsCount: info.ratingsCount,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                AppStrings.myCourseInfoMore.tr,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const AppIcon(
                AppAssets.myCourseArrowRight,
                size: AppIconSize.s16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
