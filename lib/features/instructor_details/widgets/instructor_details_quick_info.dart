// ────────────────────────────────────────────────────────────────
// InstructorDetailsQuickInfo
// Figma's "Instructor Quick Info Container": a white radius-16 card with the
// photo beside rating > name > role, then the Courses / About tab strip, whose
// tabs report a tap so the screen can swap the content below.
// Local state: none (the screen keeps the open tab).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_rating_count_row.dart';
import 'package:foxora/commons/widgets/app_segmented_tabs.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/instructor_details/constants/instructor_details_constants.dart';
import 'package:foxora/features/instructor_details/models/instructor_details_tab.dart';
import 'package:get/get.dart';

class InstructorDetailsQuickInfo extends StatelessWidget {
  const InstructorDetailsQuickInfo({
    required this.details,
    required this.selectedTab,
    required this.onTabSelected,
    super.key,
  });

  final InstructorDetails details;
  final InstructorDetailsTab selectedTab;
  final ValueChanged<InstructorDetailsTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          _Info(details: details),
          AppSegmentedTabs(
            labels: [
              AppStrings.instructorDetailsTabCourses.tr,
              AppStrings.instructorDetailsTabAbout.tr,
            ],
            selectedIndex: selectedTab.index,
            onSelected: (index) =>
                onTabSelected(InstructorDetailsTab.values[index]),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.details});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        AppThumbnail(
          asset: details.imageAsset,
          size: InstructorDetailsConstants.photoSize,
          radius: AppRadius.sm,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
            children: [
              AppRatingCountRow(
                rating: details.rating,
                ratingsCount: details.ratingsCount,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sHalf,
                children: [
                  Text(
                    details.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  // Figma shows the role on two lines; it wraps to as many as
                  // a narrow phone or a larger text size needs.
                  Text(
                    details.role,
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
