// ────────────────────────────────────────────────────────────────
// AllInstructorsCard
// Figma's "Instructor Full Card": white card (radius 24, 12 padding) with the
// preview media > photo, name and role > about text > divider > students,
// courses and rating, 12 apart. Tapping it opens the instructor's details.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/all_instructors/constants/all_instructors_constants.dart';
import 'package:foxora/features/all_instructors/widgets/all_instructors_preview.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class AllInstructorsCard extends StatelessWidget {
  const AllInstructorsCard({required this.instructor, super.key});

  final InstructorSummary instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      radius: AppRadius.xxl,
      onTap: () => AppNavigator.openInstructorSummary(instructor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          AllInstructorsPreview(asset: instructor.previewAsset),
          _Info(instructor: instructor),
          Text(
            instructor.about,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const AppHairline(),
          _Stats(instructor: instructor),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.instructor});

  final InstructorSummary instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // The photo takes the height of the text column, so the row is measured
    // by that column alone: the photo is a childless AspectRatio painting a
    // DecorationImage, which contributes no intrinsic size (an image widget
    // inside it would report the file's own height and stretch the row).
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          AspectRatio(
            aspectRatio: AllInstructorsConstants.profileAspectRatio,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.xs),
                image: DecorationImage(
                  image: AssetImage(instructor.imageAsset),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.sHalf,
              children: [
                Text(
                  instructor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                // Figma sets the role in the brand color (its
                // "on-primary-container" resolves to primary, not to the
                // ColorScheme role of that name).
                Text(
                  instructor.role,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.instructor});

  final InstructorSummary instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statStyle = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurface,
    );

    return Row(
      spacing: AppSpacing.s3,
      children: [
        AppIconLabel(
          icon: AppAssets.homeInstructorStudents,
          label: AppStrings.homeInstructorStudents.trParams({
            'count': NumberFormatters.compactCount(instructor.students),
          }),
          spacing: AppSpacing.s1Half,
          style: statStyle,
        ),
        // Courses fill the space between students and rating; the label ends
        // in an ellipsis when a larger text size or a longer translation
        // leaves it too little room.
        Expanded(
          child: _CoursesLabel(
            label: AppStrings.homeInstructorCourses.trParams({
              'count': '${instructor.courses}',
            }),
            style: statStyle,
          ),
        ),
        _Rating(rating: instructor.rating),
      ],
    );
  }
}

// The courses count as AppIconLabel draws it (16 icon, 6 gap), with the text
// shrinking into an ellipsis instead of overflowing.
class _CoursesLabel extends StatelessWidget {
  const _CoursesLabel({required this.label, required this.style});

  final String label;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s1Half,
      children: [
        const AppIcon(AppAssets.homeInstructorCourses, size: AppIconSize.s16),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }
}

class _Rating extends StatelessWidget {
  const _Rating({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s1Half,
      children: [
        const AppIcon(
          AppAssets.allInstructorsStar,
          size: AppIconSize.s18,
        ),
        Text(
          NumberFormatters.rating(rating),
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
