// ────────────────────────────────────────────────────────────────
// HomeScreen
// The Home tab: a list of Home's sections — blue header with the featured
// courses, category grid, running course, course list, top instructors,
// recommended courses and the footer — each rising in as it is built.
// HomeShellScreen puts it above the bottom navigation bar.
// Local state: the loaded HomeContent, whether loading failed, and the id of
// the latest load (a retry drops an older answer).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/features/home/models/home_content.dart';
import 'package:foxora/features/home/repositories/data_repository.dart';
import 'package:foxora/features/home/widgets/home_category_section.dart';
import 'package:foxora/features/home/widgets/home_course_list_section.dart';
import 'package:foxora/features/home/widgets/home_footer.dart';
import 'package:foxora/features/home/widgets/home_icon_drop_host.dart';
import 'package:foxora/features/home/widgets/home_instructor_section.dart';
import 'package:foxora/features/home/widgets/home_recommended_section.dart';
import 'package:foxora/features/home/widgets/home_running_course_section.dart';
import 'package:foxora/features/home/widgets/home_top_section.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const HomeRepository _repository = HomeRepository();

  HomeContent? _content;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final content = await _repository.fetchHome();
      if (!mounted || requestId != _requestId) return;
      setState(() => _content = content);
    } on Object catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    // White status bar icons over the blue header; theme-following ones over
    // the loader and the error state.
    final hasHeader = _content != null && !_hasError;
    final overlayStyle = hasHeader || context.isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
      child: AppLoadState<HomeContent>(
        data: _content,
        hasError: _hasError,
        onRetry: _load,
        builder: (context, content) => HomeIconDropHost(
          child: _HomeSections(content: content),
        ),
      ),
    );
  }
}

// The sections, top to bottom. A fixed handful of sections, so a plain
// ListView: offscreen ones are still unmounted as the page scrolls.
class _HomeSections extends StatelessWidget {
  const _HomeSections({required this.content});

  final HomeContent content;

  @override
  Widget build(BuildContext context) {
    return ListView(
      // HomeTopSection draws its blue behind the status bar and adds that
      // inset itself, so ListView's default top padding would double it. No
      // bottom padding either: the bottom bar takes the navigation inset.
      padding: EdgeInsets.zero,
      children: [
        HomeTopSection(
          user: content.user,
          featuredCourses: content.featuredCourses,
        ),
        AppFadeSlideIn(
          child: HomeCategorySection(categories: content.categories),
        ),
        AppFadeSlideIn(
          child: HomeRunningCourseSection(course: content.runningCourse),
        ),
        AppFadeSlideIn(child: HomeCourseListSection(courses: content.courses)),
        AppFadeSlideIn(
          child: HomeInstructorSection(instructors: content.instructors),
        ),
        AppFadeSlideIn(
          child: HomeRecommendedSection(courses: content.recommendedCourses),
        ),
        const AppFadeSlideIn(child: HomeFooter()),
      ],
    );
  }
}
