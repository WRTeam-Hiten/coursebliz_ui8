// ────────────────────────────────────────────────────────────────
// ExploreScreen
// The Explore tab: a pinned white top section (title, search, filter) above
// the scrolling filter chips, "Most Recommended" strip and category course
// cards, on the Primary/Fixed page background, with the bottom navigation bar
// below.
//
// Searching swaps both ends. Focusing the search field (or having text in it)
// gives the top section its search layout and hides the bottom bar; once there
// is a query the body becomes the matching courses, or the "couldn't find
// anything" state when none match. Back clears the search.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../category_courses/models/category_listing.dart';
import '../../category_courses/widgets/category_courses_filter_chips.dart';
import '../../explore_filter/widgets/explore_filter_sheet.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_tab_scaffold.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../../home/widgets/home_recommended_strip.dart';
import '../../home/widgets/home_section_heading.dart';
import '../repositories/data_repository.dart';
import '../widgets/explore_no_results.dart';
import '../widgets/explore_search_results.dart';
import '../widgets/explore_top_section.dart';

// Which body is showing; also the key that lets the switcher cross-fade them.
enum _ExploreBody { browse, results, noResults }

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const ExploreRepository _repository = ExploreRepository();

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearchChanged);
    _focusNode.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() => setState(() {});

  void _exitSearch() {
    _controller.clear();
    _focusNode.unfocus();
  }

  String get _query => _controller.text.trim();

  // The top section and bottom bar follow the field's focus too, so the layout
  // changes as the keyboard opens rather than after the first letter.
  bool get _searchLayout => _focusNode.hasFocus || _query.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final searchLayout = _searchLayout;
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    // The system back gesture leaves the search before it leaves the screen.
    return PopScope(
      canPop: !searchLayout,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exitSearch();
      },
      child: FigmaTextTheme(
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
          child: HomeTabScaffold(
            selected: HomeNavTab.explore,
            showNavigation: !searchLayout,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ExploreTopSection(
                  title: LabelKeys.exploreTitle.tr,
                  searchLayout: searchLayout,
                  controller: _controller,
                  focusNode: _focusNode,
                  onBack: _exitSearch,
                  onFilter: ExploreFilterSheet.show,
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: ThemeConstants.selectionDuration,
                    layoutBuilder: _fillLayout,
                    child: _buildBody(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_query.isEmpty) {
      return _Content(
        key: const ValueKey(_ExploreBody.browse),
        filters: _repository.getFilters(),
        recommendedCourses: _repository.getRecommendedCourses(),
        categoryTitle: _repository.getCategoryTitle(),
        categoryCourses: _repository.getCategoryCourses(),
      );
    }

    final results = _repository.searchCourses(_query);
    if (results.isEmpty) {
      return ExploreNoResults(
        key: const ValueKey(_ExploreBody.noResults),
        title: LabelKeys.exploreNoResultsTitle.tr,
        message: LabelKeys.exploreNoResultsMessage.tr,
      );
    }
    return ExploreSearchResults(
      key: const ValueKey(_ExploreBody.results),
      heading: LabelKeys.exploreSearchResultsHeading.tr,
      courses: results,
    );
  }

  // Each body fills the area under the header (the default layout would let
  // it shrink to its content), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(fit: StackFit.expand, children: [...previous, ?current]);
  }
}

// Figma's "Container": 16 padding all round, the chips and the two sections
// 14 apart. The chips and the recommended strip scroll edge to edge, so only
// the headings and the course cards sit inside the 16 side padding.
class _Content extends StatelessWidget {
  const _Content({
    super.key,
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
      // With the bottom bar showing it takes the system navigation inset and
      // the Scaffold removes it from the body (0 here); in the search layout
      // there is no bar, so the content ends clear of the inset itself.
      padding: EdgeInsetsDirectional.only(
        top: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          FadeSlideIn(child: CategoryCoursesFilterChips(filters: filters)),
          FadeSlideIn(child: _RecommendedSection(courses: recommendedCourses)),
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
              onViewAll: () => Get.toNamed(
                AppRoutes.categoryCourses,
                arguments: CategoryListing(
                  title: LabelKeys.exploreRecommendedHeading.tr,
                  filters: const [],
                  courses: courses,
                ),
              ),
            ),
          ),
        ),
        HomeRecommendedStrip(courses: courses),
      ],
    );
  }
}

// Figma's "Art & Design": a heading (its "View All" is hidden in the design)
// 14 above the course cards, each of which opens its Course Details.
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
