// ────────────────────────────────────────────────────────────────
// CategoryCoursesScreen
// The list a Home category opens: a pinned white top section (back, title,
// search, filter) above the scrolling filter chips and course cards, on the
// Primary/Fixed page background. The category comes in as the route's
// argument (a CategoryIds value) and its listing is loaded; a section that is
// not a category (Home's Courses and Recommended, Explore's Recommended)
// hands over its own CategoryListing instead, with no chips. Any other
// argument shows the error state.
//
// Local state: the listing (with the error flag), the picked chip, the search
// text (matched against the course titles), the filter sheet's picks, which
// the filter button opens on, and the courses those leave. When none match,
// the "couldn't find anything" message takes the cards' place.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/commons/widgets/app_empty_state_message.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_filter_chips.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/category_courses/repositories/data_repository.dart';
import 'package:foxora/features/category_courses/widgets/category_courses_top_section.dart';
import 'package:get/get.dart';

class CategoryCoursesScreen extends StatefulWidget {
  const CategoryCoursesScreen({super.key});

  @override
  State<CategoryCoursesScreen> createState() => _CategoryCoursesScreenState();
}

class _CategoryCoursesScreenState extends State<CategoryCoursesScreen> {
  static const CategoryCoursesRepository _repository =
      CategoryCoursesRepository();

  // The route's argument, read once on opening: the route's arguments would
  // be the next screen's while it covers this one.
  late final Object? _arguments = Get.arguments;

  CategoryListing? _listing;
  bool _hasError = false;
  int _requestId = 0;

  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _topic;
  CourseFilter _filter = CourseFilter.none;
  List<Course> _courses = const [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    unawaited(_load());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    final arguments = _arguments;
    if (arguments is CategoryListing) {
      _showListing(arguments);
      return;
    }
    if (arguments is! String) {
      // Only reached on opening (there is no retry), before the first build.
      _hasError = true;
      return;
    }
    if (_hasError) setState(() => _hasError = false);
    try {
      final listing = await _repository.fetchListing(arguments);
      if (!mounted || requestId != _requestId) return;
      setState(() => _showListing(listing));
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  void _showListing(CategoryListing listing) {
    _listing = listing;
    _refilter();
  }

  // The courses the chip, the search text and the sheet's picks leave.
  void _refilter() {
    _courses =
        _listing?.coursesMatching(
          topic: _topic,
          query: _query,
          filter: _filter,
        ) ??
        const [];
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    if (query == _query) return;
    setState(() {
      _query = query;
      _refilter();
    });
  }

  void _selectTopic(String? topic) => setState(() {
    _topic = topic;
    _refilter();
  });

  Future<void> _openFilter() async {
    final filter = await AppNavigator.showCourseFilter(_filter);
    if (!mounted || filter == null) return;
    setState(() {
      _filter = filter;
      _refilter();
    });
  }

  @override
  Widget build(BuildContext context) {
    // A wrong argument has no listing to retry.
    final canRetry = _arguments is String;

    return AppScaffold(
      topBar: CategoryCoursesTopSection(
        title: _listing?.title ?? '',
        searchController: _searchController,
        onFilter: _openFilter,
      ),
      body: AppLoadState<CategoryListing>(
        data: _listing,
        hasError: _hasError,
        onRetry: canRetry ? _load : null,
        builder: (context, listing) => _Content(
          filters: listing.filters,
          selectedFilter: _topic,
          onFilterSelected: _selectTopic,
          courses: _courses,
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round, chips then cards 14 apart. The chips
// scroll edge to edge, so only the cards sit inside the 16 side padding.
class _Content extends StatelessWidget {
  const _Content({
    required this.filters,
    required this.selectedFilter,
    required this.onFilterSelected,
    required this.courses,
  });

  final List<String> filters;
  final String? selectedFilter;
  final ValueChanged<String?> onFilterSelected;
  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      // Scrolling the list puts the keyboard away.
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsetsDirectional.only(
        top: AppSpacing.s4,
        bottom: AppSpacing.s4 + bottomInset,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          if (filters.isNotEmpty)
            AppFadeSlideIn(
              child: AppFilterChips(
                filters: filters,
                selected: selectedFilter,
                onSelected: onFilterSelected,
              ),
            ),
          AppFadeSlideIn(
            child: AppContentWidth(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.s4,
                ),
                child: courses.isEmpty
                    ? AppEmptyStateMessage(
                        title: AppStrings.exploreNoResultsTitle.tr,
                        message: AppStrings.exploreNoResultsMessage.tr,
                      )
                    : AppCourseGrid(courses: courses),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
