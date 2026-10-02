// ────────────────────────────────────────────────────────────────
// InstructorDetailsQuickInfo
// Figma's "Instructor Quick Info Container": a white radius-16 card with the
// photo beside rating > name > role, then the Courses / About tab strip, whose
// tabs report a tap so the screen can swap the content below.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/rating_count_row.dart';
import '../../../commons/widgets/segmented_tabs.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../constants/instructor_details_constants.dart';
import '../models/instructor_details.dart';
import '../models/instructor_details_tab.dart';

class InstructorDetailsQuickInfo extends StatelessWidget {
  const InstructorDetailsQuickInfo({
    super.key,
    required this.details,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final InstructorDetails details;
  final InstructorDetailsTab selectedTab;
  final ValueChanged<InstructorDetailsTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          _Info(details: details),
          SegmentedTabs(
            labels: [
              LabelKeys.instructorDetailsTabCourses.tr,
              LabelKeys.instructorDetailsTabAbout.tr,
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
      spacing: ThemeConstants.spacing12,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ThemeConstants.radius8),
            image: DecorationImage(
              image: AssetImage(details.imageAsset),
              fit: BoxFit.cover,
            ),
          ),
          child: const SizedBox.square(
            dimension: InstructorDetailsConstants.photoSize,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing8,
            children: [
              RatingCountRow(
                rating: details.rating,
                ratingsCount: details.ratingsCount,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: ThemeConstants.spacing2,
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
