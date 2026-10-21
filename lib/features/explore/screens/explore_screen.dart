// ────────────────────────────────────────────────────────────────
// ExploreScreen
// The Explore tab: a pinned white top section (title, search, filter) above
// the scrolling filter chips, "Most Recommended" strip and category course
// cards, on the Primary/Fixed page background. HomeShellScreen puts it above
// the bottom navigation bar.
//
// Searching swaps both ends. Focusing the search field (or having text in it)
// gives the top section its search layout and has the bottom bar hidden (it
// tells the shell through `onSearchChanged`); once there is a query the body
// becomes the matching courses, or the "couldn't find anything" state when
// none match. Back clears the search.
//
// The filter button opens the filter sheet on the filter in use; what Apply
// hands back narrows the results the same way the query does, so with a
// filter set the body is the matching courses even before anything is typed.
// The chips over "Art & Design" narrow that section to their topic.
//
// Local state: the field's controller and focus, the applied filter, the
// picked chip, the browse data (loaded once) and the latest search results.
// A new query or filter starts a new search; a search that finishes after a
// newer one started is dropped (`_requestId`).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/features/explore/models/explore_browse.dart';
import 'package:foxora/features/explore/repositories/data_repository.dart';
import 'package:foxora/features/explore/widgets/explore_browse_view.dart';
import 'package:foxora/features/explore/widgets/explore_search_results.dart';
import 'package:foxora/features/explore/widgets/explore_top_section.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

// Which body is showing; also the key that lets the switcher cross-fade them.
enum _ExploreBody { browse, loading, results, noResults }

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, this.onSearchChanged});

  /// Told whether the search layout is showing, each time that changes.
  final ValueChanged<bool>? onSearchChanged;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const ExploreRepository _repository = ExploreRepository();

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // The picks of the filter sheet's last Apply.
  CourseFilter _filter = CourseFilter.none;

  // The picked chip over "Art & Design", if any, and that section's courses
  // for it.
  String? _topic;
  List<Course> _categoryCourses = const [];

  ExploreBrowse? _browse;
  bool _hasBrowseError = false;

  // The query the results are for, the results of the latest search that
  // finished (kept on screen while a newer one runs) and the id of the
  // newest search started.
  String _searchedQuery = '';
  List<Course>? _results;
  bool _hasSearchError = false;
  bool _isSearching = false;
  int _requestId = 0;

  bool _wasSearchLayout = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearchChanged);
    _focusNode.addListener(_onSearchChanged);
    unawaited(_loadBrowse());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBrowse() async {
    if (_hasBrowseError) setState(() => _hasBrowseError = false);
    try {
      final browse = await _repository.fetchBrowse();
      if (!mounted) return;
      setState(() {
        _browse = browse;
        _categoryCourses = browse.listing.coursesMatching(topic: _topic);
      });
    } on Object {
      if (!mounted) return;
      setState(() => _hasBrowseError = true);
    }
  }

  // Runs the search for the current query and filter; only the newest
  // search's answer is shown.
  Future<void> _search() async {
    final requestId = ++_requestId;
    final query = _query;
    final filter = _filter;
    setState(() {
      _searchedQuery = query;
      _isSearching = true;
      _hasSearchError = false;
    });
    try {
      final results = await _repository.searchCourses(
        query: query,
        filter: filter,
      );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _results = results;
        _isSearching = false;
      });
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _hasSearchError = true;
        _isSearching = false;
      });
    }
  }

  void _onSearchChanged() {
    final isSearchLayout = _isSearchLayout;
    if (_query != _searchedQuery) {
      if (_isBrowsing) {
        // Back to browsing: forget the search, and drop any still running.
        _requestId++;
        setState(() {
          _searchedQuery = '';
          _results = null;
          _isSearching = false;
        });
      } else {
        unawaited(_search());
      }
    } else if (isSearchLayout != _wasSearchLayout) {
      setState(() {});
    }
    if (isSearchLayout != _wasSearchLayout) {
      _wasSearchLayout = isSearchLayout;
      widget.onSearchChanged?.call(isSearchLayout);
    }
  }

  Future<void> _openFilter() async {
    final filter = await AppNavigator.showCourseFilter(_filter);
    if (!mounted || filter == null) return;
    setState(() => _filter = filter);
    if (_isBrowsing) {
      _requestId++;
      setState(() => _results = null);
    } else {
      await _search();
    }
  }

  void _selectTopic(String? topic) => setState(() {
    _topic = topic;
    _categoryCourses =
        _browse?.listing.coursesMatching(topic: topic) ?? const [];
  });

  void _exitSearch() {
    _controller.clear();
    _focusNode.unfocus();
  }

  String get _query => _controller.text.trim();

  bool get _isBrowsing => _query.isEmpty && _filter.isEmpty;

  // The top section and bottom bar follow the field's focus too, so the layout
  // changes as the keyboard opens rather than after the first letter.
  bool get _isSearchLayout => _focusNode.hasFocus || _query.isNotEmpty;

  _ExploreBody get _body {
    if (_isBrowsing) return _ExploreBody.browse;
    final results = _results;
    if (results == null || _hasSearchError) return _ExploreBody.loading;
    return results.isEmpty ? _ExploreBody.noResults : _ExploreBody.results;
  }

  @override
  Widget build(BuildContext context) {
    final isSearchLayout = _isSearchLayout;
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = context.isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    final body = _body;

    // The system back gesture leaves the search before it leaves the screen.
    return PopScope(
      canPop: !isSearchLayout,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exitSearch();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExploreTopSection(
              title: AppStrings.exploreTitle.tr,
              isSearchLayout: isSearchLayout,
              controller: _controller,
              focusNode: _focusNode,
              onBack: _exitSearch,
              onFilter: _openFilter,
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: AppDurations.selection,
                layoutBuilder: _fillLayout,
                child: body == _ExploreBody.browse
                    ? AppLoadState<ExploreBrowse>(
                        key: const ValueKey(_ExploreBody.browse),
                        data: _browse,
                        hasError: _hasBrowseError,
                        onRetry: _loadBrowse,
                        builder: (context, browse) => ExploreBrowseView(
                          browse: browse,
                          selectedTopic: _topic,
                          onTopicSelected: _selectTopic,
                          categoryCourses: _categoryCourses,
                        ),
                      )
                    : AppLoadState<List<Course>>(
                        key: ValueKey(body),
                        data: _results,
                        isLoading: _results == null && _isSearching,
                        hasError: _hasSearchError,
                        onRetry: _search,
                        isEmpty: (results) => results.isEmpty,
                        empty: AppEmptyState(
                          title: AppStrings.exploreNoResultsTitle.tr,
                          message: AppStrings.exploreNoResultsMessage.tr,
                        ),
                        builder: (context, results) => ExploreSearchResults(
                          heading: AppStrings.exploreSearchResultsHeading.tr,
                          courses: results,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Each body fills the area under the header (the default layout would let
  // it shrink to its content), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(fit: StackFit.expand, children: [...previous, ?current]);
  }
}
