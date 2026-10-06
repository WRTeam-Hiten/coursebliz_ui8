// ────────────────────────────────────────────────────────────────
// HomeRunningCourseInfo
// The top of a course in progress: the 60 thumbnail beside its title and the
// chapters-done / hours-left line. Shared by Home's "Keep it Up" card and My
// Learning's course cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_icon_label.dart';
import 'home_step_divider.dart';
import 'home_thumbnail.dart';

class HomeRunningCourseInfo extends StatelessWidget {
  const HomeRunningCourseInfo({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
  });

  final String imageAsset;
  final String title;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurface,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing16,
      children: [
        HomeThumbnail(asset: imageAsset, size: HomeConstants.runningThumbSize),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing8,
            children: [
              Text(
                title,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              // Fits as drawn on phones from 360dp; a narrower one scales it
              // down rather than overflowing.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                  spacing: ThemeConstants.spacing12,
                  children: [
                    HomeIconLabel(
                      icon: AssetsConstants.homeBook,
                      label: LabelKeys.homeChaptersProgress.trParams({
                        'current': '$completedChapters',
                        'total': '$totalChapters',
                      }),
                      style: statStyle,
                      spacing: ThemeConstants.spacing6,
                    ),
                    const HomeStepDivider(),
                    HomeIconLabel(
                      icon: AssetsConstants.homeSmallTimer,
                      label: LabelKeys.homeHoursLeft.trParams({
                        'count': '$hoursLeft',
                      }),
                      style: statStyle,
                      spacing: ThemeConstants.spacing6,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
