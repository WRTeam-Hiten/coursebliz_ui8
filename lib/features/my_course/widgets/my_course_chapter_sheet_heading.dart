// ────────────────────────────────────────────────────────────────
// MyCourseChapterSheetHeading
// Figma's "Heading Bottomsheet" on the Chapter Details sheet: 16 padding, the
// book badge 16 before the chapter's title over "6 Lectures | 1 Assessment",
// and the close button 10 after them at the top. Each count keeps to one line
// and ends in an ellipsis when there is no room.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_info_divider.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_chapter_details.dart';
import 'package:get/get.dart';

class MyCourseChapterSheetHeading extends StatelessWidget {
  const MyCourseChapterSheetHeading({
    required this.title,
    required this.details,
    super.key,
  });

  final String title;
  final MyCourseChapterDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: Row(
              spacing: AppSpacing.s4,
              children: [
                const _BookBadge(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s1,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      _Counts(details: details),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}

// Figma's "Icon": the book on a rounded low surface, 12 of padding.
class _BookBadge extends StatelessWidget {
  const _BookBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: const Padding(
        padding: EdgeInsetsDirectional.all(AppSpacing.s3),
        child: AppIcon(
          AppAssets.courseDetailsStatChapters,
          size: AppIconSize.s24,
        ),
      ),
    );
  }
}

// "6 Lectures | 1 Assessment": the divider stretches to the text's height.
class _Counts extends StatelessWidget {
  const _Counts({required this.details});

  final MyCourseChapterDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return IntrinsicHeight(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s2Half,
        children: [
          Flexible(
            child: Text(
              AppStrings.homeLecturesCount.trParams({
                'count': '${details.lectures}',
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          const AppInfoDivider(),
          Flexible(
            child: Text(
              AppStrings.homeAssessmentCount.trParams({
                'count': '${details.assessments}',
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}
