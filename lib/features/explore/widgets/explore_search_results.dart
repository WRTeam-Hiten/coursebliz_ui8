// ────────────────────────────────────────────────────────────────
// ExploreSearchResults
// Figma's results body: "Here is what we found" > the matching course cards,
// 14 apart, in the same list the category screens use.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../../home/widgets/home_section_heading.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    super.key,
    required this.heading,
    required this.courses,
  });

  final String heading;
  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // The search layout has no bottom bar, so the list ends clear of the
      // system navigation inset instead of under it.
      padding: EdgeInsetsDirectional.only(
        top: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
      ),
      child: HomeContentWidth(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing14,
            children: [
              HomeSectionHeading(title: heading, showViewAll: false),
              HomeCourseList(courses: courses, opensDetails: true),
            ],
          ),
        ),
      ),
    );
  }
}
