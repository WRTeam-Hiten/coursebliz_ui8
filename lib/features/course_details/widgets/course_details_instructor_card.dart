// ────────────────────────────────────────────────────────────────
// CourseDetailsInstructorCard
// Figma's "Instructor Container": a flat white radius-12 card with the
// instructor's photo, name + rating and role. It opens the instructor's
// profile.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/course_details/constants/course_details_constants.dart';
import 'package:foxora/utils/formatters.dart';

class CourseDetailsInstructorCard extends StatelessWidget {
  const CourseDetailsInstructorCard({required this.instructor, super.key});

  final Instructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppDetailsCard(
      radius: AppRadius.md,
      hasShadow: false,
      onTap: () => AppNavigator.openInstructor(instructor),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s3,
        children: [
          AppThumbnail(
            asset: instructor.imageAsset,
            size: CourseDetailsConstants.instructorImageSize,
            radius: AppRadius.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s1,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: CourseDetailsConstants.instructorRatingEndInset,
                  ),
                  child: Row(
                    spacing: AppSpacing.s2Half,
                    children: [
                      Expanded(
                        child: Text(
                          instructor.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                      Row(
                        spacing: AppSpacing.s1,
                        children: [
                          const AppIcon(
                            AppAssets.homeStar,
                            size: AppIconSize.s16,
                          ),
                          Text(
                            NumberFormatters.rating(instructor.rating),
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  instructor.role,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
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
