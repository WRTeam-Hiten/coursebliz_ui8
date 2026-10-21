// ────────────────────────────────────────────────────────────────
// ExploreSearchResults
// Figma's results body: "Here is what we found" over the matching course
// cards, 14 apart, in the same list the category screens use.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/commons/widgets/app_section_header.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    required this.heading,
    required this.courses,
    super.key,
  });

  final String heading;
  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // The search layout has no bottom bar, so the list ends clear of the
      // system navigation inset instead of under it.
      padding: EdgeInsetsDirectional.only(
        top: AppSpacing.s4,
        bottom: AppSpacing.s4 + MediaQuery.paddingOf(context).bottom,
      ),
      child: AppContentWidth(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s3Half,
            children: [
              AppSectionHeader(title: heading, showViewAll: false),
              AppCourseGrid(courses: courses),
            ],
          ),
        ),
      ),
    );
  }
}
