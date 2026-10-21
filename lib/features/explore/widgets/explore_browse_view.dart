// ────────────────────────────────────────────────────────────────
// ExploreBrowseView
// Explore's body before anything is searched or filtered (Figma's
// "Container"): 16 padding top and bottom, the filter chips, the "Most
// Recommended" strip and the category section 14 apart. The chips and the
// strip scroll edge to edge, so only the headings and the course cards sit
// inside the 16 side padding. Each part rises in on its own.
// Local state: none (the screen keeps the picked chip).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/commons/widgets/app_course_strip.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_filter_chips.dart';
import 'package:foxora/commons/widgets/app_section_header.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/explore/models/explore_browse.dart';
import 'package:get/get.dart';

class ExploreBrowseView extends StatelessWidget {
  const ExploreBrowseView({
    required this.browse,
    required this.selectedTopic,
    required this.onTopicSelected,
    required this.categoryCourses,
    super.key,
  });

  final ExploreBrowse browse;

  /// The picked chip over the category section, if any.
  final String? selectedTopic;
  final ValueChanged<String?> onTopicSelected;

  /// The category section's courses for [selectedTopic].
  final List<Course> categoryCourses;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // With the bottom bar showing it takes the system navigation inset and
      // the Scaffold removes it from the body (0 here); in the search layout
      // there is no bar, so the content ends clear of the inset itself.
      padding: EdgeInsetsDirectional.only(
        top: AppSpacing.s4,
        bottom: AppSpacing.s4 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          AppFadeSlideIn(
            child: AppFilterChips(
              filters: browse.listing.filters,
              selected: selectedTopic,
              onSelected: onTopicSelected,
            ),
          ),
          AppFadeSlideIn(
            child: _RecommendedSection(courses: browse.recommended),
          ),
          AppFadeSlideIn(
            child: _CategorySection(
              title: browse.listing.title,
              courses: categoryCourses,
            ),
          ),
        ],
      ),
    );
  }
}

// Figma's "Most Recommended": heading with its brand-colored "View All", 14
// above the strip of tall cards. "View All" lists the same courses on the
// course listing screen.
class _RecommendedSection extends StatelessWidget {
  const _RecommendedSection({required this.courses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3Half,
      children: [
        AppContentWidth(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s4,
            ),
            child: AppSectionHeader(
              title: AppStrings.exploreRecommendedHeading.tr,
              onViewAll: () => AppNavigator.openCourseListing(
                CategoryListing(
                  title: AppStrings.exploreRecommendedHeading.tr,
                  filters: const [],
                  courses: courses,
                ),
              ),
            ),
          ),
        ),
        AppCourseStrip(courses: courses),
      ],
    );
  }
}

// Figma's "Art & Design": a heading (its "View All" is hidden in the design)
// 14 above the course cards, each of which opens its Course Details.
class _CategorySection extends StatelessWidget {
  const _CategorySection({required this.title, required this.courses});

  final String title;
  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return AppContentWidth(
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3Half,
          children: [
            AppSectionHeader(title: title, showViewAll: false),
            AppCourseGrid(courses: courses),
          ],
        ),
      ),
    );
  }
}
