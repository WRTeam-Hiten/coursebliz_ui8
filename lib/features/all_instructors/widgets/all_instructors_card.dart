// ────────────────────────────────────────────────────────────────
// AllInstructorsCard
// Figma's "Instructor Full Card": white card (radius 24, 12 padding) with the
// preview media > photo, name and role > about text > divider > students,
// courses and rating, 12 apart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_icon_label.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/all_instructors_constants.dart';
import '../models/all_instructor.dart';
import 'all_instructors_preview.dart';

class AllInstructorsCard extends StatelessWidget {
  const AllInstructorsCard({super.key, required this.instructor});

  final AllInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HomeCard(
      radius: ThemeConstants.radius24,
      onTap: () =>
          Get.toNamed(AppRoutes.instructorDetails, arguments: instructor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          AllInstructorsPreview(asset: instructor.previewAsset),
          _Info(instructor: instructor),
          Text(
            instructor.about,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const Hairline(),
          _Stats(instructor: instructor),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.instructor});

  final AllInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // The photo takes the height of the text column, so the row is measured
    // by that column alone (the photo is a childless AspectRatio, which
    // contributes no intrinsic size).
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          AspectRatio(
            aspectRatio: AllInstructorsConstants.profileAspectRatio,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(ThemeConstants.radius6),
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
              spacing: ThemeConstants.spacing2,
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

  final AllInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statStyle = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurface,
    );

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeIconLabel(
          icon: AssetsConstants.homeInstructorStudents,
          label: LabelKeys.homeInstructorStudents.trParams({
            'count': NumberFormatters.compactCount(instructor.students),
          }),
          spacing: ThemeConstants.spacing6,
          style: statStyle,
        ),
        // Courses fill the space between students and rating; the FittedBox
        // only steps in when a larger text size or a longer translation would
        // overflow it.
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: HomeIconLabel(
              icon: AssetsConstants.homeInstructorCourses,
              label: LabelKeys.homeInstructorCourses.trParams({
                'count': '${instructor.courses}',
              }),
              spacing: ThemeConstants.spacing6,
              style: statStyle,
            ),
          ),
        ),
        _Rating(rating: instructor.rating),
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
      spacing: ThemeConstants.spacing6,
      children: [
        const HomeSvgIcon(
          AssetsConstants.allInstructorsStar,
          size: ThemeConstants.iconSize18,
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
