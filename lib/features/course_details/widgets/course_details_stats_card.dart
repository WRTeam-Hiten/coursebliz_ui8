// ────────────────────────────────────────────────────────────────
// CourseDetailsStatsCard
// Figma's "Course Stats Container": a 2 x 2 grid of icon + value / name
// pairs (chapters, milestones, lectures, level).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/course_details.dart';
import 'course_details_card.dart';

class CourseDetailsStatsCard extends StatelessWidget {
  const CourseDetailsStatsCard({super.key, required this.details});

  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    return CourseDetailsCard(
      child: Column(
        spacing: ThemeConstants.spacing14,
        children: [
          Row(
            spacing: ThemeConstants.spacing14,
            children: [
              Expanded(
                child: _Stat(
                  icon: AssetsConstants.courseDetailsStatChapters,
                  value: '${details.chapters.length}',
                  label: LabelKeys.courseDetailsStatChapters.tr,
                ),
              ),
              Expanded(
                child: _Stat(
                  icon: AssetsConstants.courseDetailsStatMilestones,
                  value: _plus(details.milestones),
                  label: LabelKeys.courseDetailsStatMilestones.tr,
                ),
              ),
            ],
          ),
          Row(
            spacing: ThemeConstants.spacing14,
            children: [
              Expanded(
                child: _Stat(
                  icon: AssetsConstants.courseDetailsStatLectures,
                  value: _plus(details.lectures),
                  label: LabelKeys.courseDetailsStatLectures.tr,
                ),
              ),
              Expanded(
                child: _Stat(
                  icon: AssetsConstants.courseDetailsStatLevel,
                  value: details.level,
                  label: LabelKeys.courseDetailsStatLevel.tr,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _plus(int count) =>
      LabelKeys.courseDetailsCountPlus.trParams({'count': '$count'});
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.value, required this.label});

  final String icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
            child: HomeSvgIcon(icon, size: ThemeConstants.iconSize24),
          ),
        ),
        // Each line scales down on a phone too narrow for Figma's 96 column
        // instead of being cut off.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing2,
            children: [
              _ScaleDownText(
                value,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              _ScaleDownText(
                label,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScaleDownText extends StatelessWidget {
  const _ScaleDownText(this.text, {required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, maxLines: 1, style: style),
    );
  }
}
