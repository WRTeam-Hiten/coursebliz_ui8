// ────────────────────────────────────────────────────────────────
// MyCourseInfoCard
// Figma's "Course Card" on the Course Info tab: an outlined radius-16 card with
// the 90 square thumbnail beside the title, the duration / students line and,
// at the bottom, the rating with its review count and a "More" action. The
// whole card is a button that opens the Course Info page of the same course.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/rating_count_row.dart';
import '../../../commons/widgets/scale_down_to_width.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_icon_label.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_info.dart';

class MyCourseInfoCard extends StatelessWidget {
  const MyCourseInfoCard({super.key, required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HomeCard(
      borderColor: context.appColorExtension.outlineDim,
      onTap: () => Get.toNamed(AppRoutes.courseInfo, arguments: info.details),
      child: Row(
        spacing: ThemeConstants.spacing14,
        children: [
          HomeThumbnail(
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
                spacing: ThemeConstants.spacing12,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: ThemeConstants.spacing8,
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

// Duration, then the students taking the rest of the line. On a column
// narrower than the two need (a small phone, or larger text) the line scales
// down to fit rather than overflowing.
class _Stats extends StatelessWidget {
  const _Stats({required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ScaleDownToWidth(
      child: IntrinsicWidth(
        child: Row(
          spacing: ThemeConstants.spacing10,
          children: [
            HomeIconLabel(
              icon: AssetsConstants.homeTimer,
              label: LabelKeys.homeDurationDays.trParams({
                'count': '${info.durationDays}',
              }),
              style: style,
            ),
            Expanded(
              child: HomeIconLabel(
                icon: AssetsConstants.homeUsers,
                label: NumberFormatters.compactCount(info.students),
                style: style,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// The rating and review count take the slack; "More" keeps its natural width at
// the end. The rating scales down when the column is too narrow for both.
class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.info});

  final MyCourseInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: ThemeConstants.spacing20,
      children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: RatingCountRow(
              rating: info.rating,
              ratingsCount: info.ratingsCount,
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: ThemeConstants.spacing6,
          children: [
            Text(
              LabelKeys.myCourseInfoMore.tr,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const HomeSvgIcon(
              AssetsConstants.myCourseArrowRight,
              size: ThemeConstants.iconSize16,
            ),
          ],
        ),
      ],
    );
  }
}
