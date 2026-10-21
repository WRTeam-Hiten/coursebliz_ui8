// ────────────────────────────────────────────────────────────────
// MY COURSE SCREEN
// What a finished payment, a bought course's play button or Course Details'
// Free Preview opens, on the bright surface.
// Layout: status-bar strip (which stays put) → the loaded page (MyCourseBody:
// player, actions, playing lesson, tabbed panel, and the Discussion tab's
// message bar). While the course loads (or when it fails, or the route was
// opened without a course) a bare back bar takes the strip's place, since the
// player's back arrow only comes with the loaded page.
// Local state: the course from the route, its loaded content, the error flag
// and the id of the latest load.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_status_bar_strip.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/my_course/models/my_course_content.dart';
import 'package:foxora/features/my_course/repositories/data_repository.dart';
import 'package:foxora/features/my_course/widgets/my_course_body.dart';
import 'package:get/get.dart';

class MyCourseScreen extends StatefulWidget {
  const MyCourseScreen({super.key});

  @override
  State<MyCourseScreen> createState() => _MyCourseScreenState();
}

class _MyCourseScreenState extends State<MyCourseScreen> {
  static const MyCourseRepository _repository = MyCourseRepository();

  // The course that was bought, read once on opening: the route's arguments
  // would be the next screen's while it covers this one.
  Course? _course;
  MyCourseContent? _content;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    final course = arguments is Course ? arguments : null;
    _course = course;
    // Without a course there is nothing to load: the page shows the error.
    if (course == null) {
      _hasError = true;
    } else {
      unawaited(_load(course));
    }
  }

  Future<void> _load(Course course) async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final content = await _repository.fetchContent(course);
      if (!mounted || requestId != _requestId) return;
      setState(() => _content = content);
    } on Exception {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = _course;
    final content = _content;

    return AppScaffold(
      // Sits on the bright surface, not the page background.
      backgroundColor: Theme.of(context).colorScheme.surfaceBright,
      topBar: content == null || _hasError
          ? const AppTopBar.bare()
          : const AppStatusBarStrip(),
      body: AppLoadState<MyCourseContent>(
        data: content,
        hasError: _hasError,
        onRetry: course == null ? null : () => unawaited(_load(course)),
        builder: (context, content) => MyCourseBody(content: content),
      ),
    );
  }
}
