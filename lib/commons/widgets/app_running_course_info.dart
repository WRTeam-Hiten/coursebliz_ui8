// ────────────────────────────────────────────────────────────────
// AppRunningCourseInfo
// The top of a course in progress: the 60 thumbnail beside its title and the
// chapters-done / hours-left line. Shared by Home's "Keep it Up" card and My
// Learning's course cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/commons/widgets/app_step_divider.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// A running course's thumbnail, title, chapter progress and hours left.
class AppRunningCourseInfo extends StatelessWidget {
  /// Shows the course's progress.
  const AppRunningCourseInfo({
    required this.imageAsset,
    required this.title,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
    super.key,
  });

  /// The course image asset.
  final String imageAsset;

  /// The course title.
  final String title;

  /// Chapters finished.
  final int completedChapters;

  /// Chapters in the course.
  final int totalChapters;

  /// Hours of content left.
  final int hoursLeft;

  static const double _thumbSize = 60;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurface,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s4,
      children: [
        AppThumbnail(asset: imageAsset, size: AppRunningCourseInfo._thumbSize),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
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
                  spacing: AppSpacing.s3,
                  children: [
                    AppIconLabel(
                      icon: AppAssets.homeBook,
                      label: AppStrings.homeChaptersProgress.trParams({
                        'current': '$completedChapters',
                        'total': '$totalChapters',
                      }),
                      style: statStyle,
                      spacing: AppSpacing.s1Half,
                    ),
                    const AppStepDivider(),
                    AppIconLabel(
                      icon: AppAssets.homeSmallTimer,
                      label: AppStrings.homeHoursLeft.trParams({
                        'count': '$hoursLeft',
                      }),
                      style: statStyle,
                      spacing: AppSpacing.s1Half,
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
