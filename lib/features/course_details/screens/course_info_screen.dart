// ────────────────────────────────────────────────────────────────
// COURSE INFO SCREEN
// What the course card on My Course's Course Info tab opens: Course Details'
// page for a course the user already has.
// Layout: pinned "Course Info" top bar → scrolling plain cover with the
// summary (no price, no like button), stats, outcomes and reviews cards over
// it, on Primary/Fixed. No bottom bar.
// It shows the details that were passed in (the same ones the card is drawn
// from), so the page always matches the card; opened without them it shows
// the error state.
// Local state: none (the details come with the route).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_reviews_card.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/features/course_details/widgets/course_details_layout.dart';
import 'package:foxora/features/course_details/widgets/course_details_outcomes_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_stats_card.dart';
import 'package:foxora/features/course_details/widgets/course_details_summary_card.dart';
import 'package:get/get.dart';

class CourseInfoScreen extends StatelessWidget {
  const CourseInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    final details = arguments is CourseDetails ? arguments : null;

    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.courseInfoTitle.tr),
      body: AppLoadState<CourseDetails>(
        data: details,
        hasError: details == null,
        builder: (context, details) => CourseDetailsLayout.info(
          imageAsset: details.imageAsset,
          cards: [
            CourseDetailsSummaryCard(details: details, hasPrice: false),
            CourseDetailsStatsCard(details: details),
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
