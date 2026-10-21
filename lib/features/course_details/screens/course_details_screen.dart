// ────────────────────────────────────────────────────────────────
// COURSE DETAILS SCREEN
// What a course card opens (Recommended, Explore, Home's Keep it Up).
// Layout: status-bar strip (which stays put) → scrolling cover with the
// summary, stats, instructor, chapters, certificate, outcomes and reviews
// cards over it; sticky Free Preview / Enroll Now bar, on Primary/Fixed.
// While the details load (or when they fail, or the route was opened without
// a course) a bare back bar takes the strip's place, since the cover's back
// button only comes with the loaded page.
// Local state: the course from the route, its loaded details, the error flag
// and the id of the latest load.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_certificate.dart';
import 'package:foxora/commons/widgets/app_course_actions.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_reviews_card.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_status_bar_strip.dart';
import 'package:foxora/commons/widgets/app_sticky_bar.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/data/course_details_repository.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/features/course_details/widgets/course_details_chapters_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_instructor_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_layout.dart';
import 'package:foxora/features/course_details/widgets/course_details_outcomes_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_stats_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_summary_card.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  static const CourseDetailsRepository _repository = CourseDetailsRepository();

  Course? _course;
  CourseDetails? _details;
  bool _hasError = false;
  int _requestId = 0;
  bool _hasStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) return;
    _hasStarted = true;
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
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
      final details = await _repository.fetchCourseDetails(course);
      if (!mounted || requestId != _requestId) return;
      setState(() => _details = details);
    } on Exception {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = _course;
    final details = _details;

    return AppScaffold(
      topBar: details == null || _hasError
          ? const AppTopBar.bare()
          : const AppStatusBarStrip(),
      bottomBar: course == null
          ? null
          : AppStickyBar(
              child: AppCourseActions(
                onFreePreview: () => AppNavigator.openMyCourse(course: course),
                onEnrollNow: () => AppNavigator.openCheckout(course),
              ),
            ),
      body: AppLoadState<CourseDetails>(
        data: details,
        hasError: _hasError,
        onRetry: course == null ? null : () => unawaited(_load(course)),
        builder: (context, details) => CourseDetailsLayout(
          imageAsset: details.imageAsset,
          cards: [
            CourseDetailsSummaryCard(
              details: details,
              favoriteKey: course?.favoriteKey ?? details.title,
            ),
            CourseDetailsStatsCard(details: details),
            CourseDetailsInstructorCard(instructor: details.instructor),
            CourseDetailsChaptersCard(
              chapters: details.chapters,
              durationHours: details.durationHours,
            ),
            AppCertificate(title: details.certificateTitle),
            CourseDetailsOutcomesCard(
              outcomes: details.outcomes,
              requirements: details.requirements,
            ),
            AppReviewsCard(
              rating: details.rating,
              reviewsCount: details.reviewsCount,
              ratingBars: details.ratingBars,
              reviews: details.reviews,
              onViewAll: () => AppNavigator.openCourseReviews(details),
            ),
          ],
        ),
      ),
    );
  }
}
