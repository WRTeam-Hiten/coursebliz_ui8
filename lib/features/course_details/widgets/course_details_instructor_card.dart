// ────────────────────────────────────────────────────────────────
// CourseDetailsInstructorCard
// Figma's "Instructor Container": a flat white radius-12 card with the
// instructor's photo, name + rating and role. It opens the instructor's profile.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../utils/number_formatters.dart';
import '../../home/models/home_instructor.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/course_details_constants.dart';
import 'course_details_card.dart';

class CourseDetailsInstructorCard extends StatelessWidget {
  const CourseDetailsInstructorCard({super.key, required this.instructor});

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CourseDetailsCard(
      radius: ThemeConstants.radius12,
      hasShadow: false,
      onTap: () =>
          Get.toNamed(AppRoutes.instructorDetails, arguments: instructor),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing12,
        children: [
          HomeThumbnail(
            asset: instructor.imageAsset,
            size: CourseDetailsConstants.instructorImageSize,
            radius: ThemeConstants.radius8,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing4,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: CourseDetailsConstants.instructorRatingEndInset,
                  ),
                  child: Row(
                    spacing: ThemeConstants.spacing10,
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
                        spacing: ThemeConstants.spacing4,
                        children: [
                          const HomeSvgIcon(
                            AssetsConstants.homeStar,
                            size: ThemeConstants.iconSize16,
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
