// ────────────────────────────────────────────────────────────────
// ExploreScreen
// The Explore tab: a pinned white top section (title, search, filter) above
// the scrolling filter chips, "Most Recommended" strip and category course
// cards, on the Primary/Fixed page background, with the bottom navigation bar
// below.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../category_courses/widgets/category_courses_filter_chips.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_bottom_nav_bar.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../../home/widgets/home_recommended_strip.dart';
import '../../home/widgets/home_section_heading.dart';
import '../repositories/data_repository.dart';
import '../widgets/explore_top_section.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const ExploreRepository _repository = ExploreRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          bottomNavigationBar: const HomeBottomNavBar(
            selected: HomeNavTab.explore,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExploreTopSection(title: LabelKeys.exploreTitle.tr),
              Expanded(
                child: _Content(
                  filters: _repository.getFilters(),
                  recommendedCourses: _repository.getRecommendedCourses(),
                  categoryTitle: _repository.getCategoryTitle(),
                  categoryCourses: _repository.getCategoryCourses(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Container": 16 padding all round, the chips and the two sections
// 14 apart. The chips and the recommended strip scroll edge to edge, so only
// the headings and the course cards sit inside the 16 side padding.
class _Content extends StatelessWidget {
  const _Content({
    required this.filters,
    required this.recommendedCourses,
    required this.categoryTitle,
    required this.categoryCourses,
  });

  final List<String> filters;
  final List<HomeCourse> recommendedCourses;
  final String categoryTitle;
  final List<HomeCourse> categoryCourses;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // No bottom inset: the bottom bar takes the system navigation inset,
      // and the Scaffold removes it from the body.
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: ThemeConstants.spacing16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          FadeSlideIn(child: CategoryCoursesFilterChips(filters: filters)),
          FadeSlideIn(
            child: _RecommendedSection(courses: recommendedCourses),
          ),
          FadeSlideIn(
            child: _CategorySection(
              title: categoryTitle,
              courses: categoryCourses,
            ),
          ),
        ],
      ),
    );
  }
}

// Figma's "Most Recommended": heading with its brand-colored "View All", 14
// above the strip of tall cards.
class _RecommendedSection extends StatelessWidget {
  const _RecommendedSection({required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing14,
      children: [
        HomeContentWidth(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing16,
            ),
            child: HomeSectionHeading(
              title: LabelKeys.exploreRecommendedHeading.tr,
              viewAllIcon: AssetsConstants.homeArrowRight,
            ),
          ),
        ),
        HomeRecommendedStrip(courses: courses),
      ],
    );
  }
}

// Figma's "Art & Design": a heading (its "View All" is hidden in the design)
// 14 above the course cards.
class _CategorySection extends StatelessWidget {
  const _CategorySection({required this.title, required this.courses});

  final String title;
  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return HomeContentWidth(
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing14,
          children: [
            HomeSectionHeading(title: title, showViewAll: false),
            HomeCourseList(courses: courses),
          ],
        ),
      ),
    );
  }
}
