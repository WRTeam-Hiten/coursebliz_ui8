// ────────────────────────────────────────────────────────────────
// FavoriteCoursesScreen
// What the "Favorites" row on the Profile tab opens.
// Layout: pinned white top bar → the courses hearted anywhere in the app as
// course cards, on the Primary/Fixed page background. With no favorites it
// shows the empty state in the illustration the empty Explore search uses.
// Local state: the loaded courses, the error flag and the current request id.
// The list reloads whenever a heart changes (FavoritesService.keys).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/favorites_service.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/favorite_courses/repositories/data_repository.dart';
import 'package:get/get.dart';

class FavoriteCoursesScreen extends StatefulWidget {
  const FavoriteCoursesScreen({super.key});

  @override
  State<FavoriteCoursesScreen> createState() => _FavoriteCoursesScreenState();
}

class _FavoriteCoursesScreenState extends State<FavoriteCoursesScreen> {
  static const FavoriteCoursesRepository _repository =
      FavoriteCoursesRepository();

  final ValueNotifier<List<String>> _keys = FavoritesService.instance.keys;

  List<Course>? _courses;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _keys.addListener(_onKeysChanged);
    unawaited(_load());
  }

  @override
  void dispose() {
    _keys.removeListener(_onKeysChanged);
    super.dispose();
  }

  void _onKeysChanged() => unawaited(_load());

  // Keeps the courses on screen while a heart change reloads them, so the
  // list does not blink through the loader.
  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final courses = await _repository.fetchCourses(_keys.value);
      if (!mounted || requestId != _requestId) return;
      setState(() => _courses = courses);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.favoriteCoursesTitle.tr),
      body: AppLoadState<List<Course>>(
        data: _courses,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (courses) => courses.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.favoriteCoursesEmptyTitle.tr,
          message: AppStrings.favoriteCoursesEmptyMessage.tr,
        ),
        builder: (context, courses) =>
            AppScrollBody(child: AppCourseGrid(courses: courses)),
      ),
    );
  }
}
