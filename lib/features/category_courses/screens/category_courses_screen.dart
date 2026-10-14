// ────────────────────────────────────────────────────────────────
// CategoryCoursesScreen
// The list a Home category opens: a pinned white top section (back, title,
// search, filter) above the scrolling filter chips and course cards, on the
// Primary/Fixed page background. The category comes in as the route's
// argument (a CategoryIds value), and each one lists its own courses. A section
// that is not a category (Home's Courses and Recommended, Explore's
// Recommended) hands over its own CategoryListing instead, with no chips.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../models/category_listing.dart';
import '../repositories/data_repository.dart';
import '../widgets/category_courses_filter_chips.dart';
import '../widgets/category_courses_top_section.dart';

class CategoryCoursesScreen extends StatefulWidget {
  const CategoryCoursesScreen({super.key});

  @override
  State<CategoryCoursesScreen> createState() => _CategoryCoursesScreenState();
}

class _CategoryCoursesScreenState extends State<CategoryCoursesScreen> {
  static const CategoryCoursesRepository _repository =
      CategoryCoursesRepository();

  // The category that was tapped, read once on opening: the route's arguments
  // would be the next screen's while it covers this one.
  late final CategoryListing _listing;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    _listing = switch (arguments) {
      CategoryListing() => arguments,
      String() => _repository.getListing(arguments),
      _ => _repository.getListing(null),
    };
  }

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
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CategoryCoursesTopSection(title: _listing.title),
              Expanded(
                child: _Content(
                  filters: _listing.filters,
                  courses: _listing.courses,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round, chips then cards 14 apart. The chips
// scroll edge to edge, so only the cards sit inside the 16 side padding.
class _Content extends StatelessWidget {
  const _Content({required this.filters, required this.courses});

  final List<String> filters;
  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.only(
        top: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16 + bottomInset,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          if (filters.isNotEmpty)
            FadeSlideIn(child: CategoryCoursesFilterChips(filters: filters)),
          FadeSlideIn(
            child: HomeContentWidth(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: ThemeConstants.spacing16,
                ),
                child: HomeCourseList(courses: courses),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
