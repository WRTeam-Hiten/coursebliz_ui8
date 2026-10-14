// ────────────────────────────────────────────────────────────────
// CourseDetailsScreen
// What a Recommended course card, an Explore course card (or Home's Keep it Up
// Start Learning) opens:
// the status-bar strip (which stays put), then a scrolling page of the course
// cover and its cards — summary, stats, instructor, chapters, certificate,
// outcomes, rating & reviews — with the Free Preview / Enroll Now bar fixed to
// the bottom, on the Primary/Fixed page background. Each course shows its own
// details (see CourseDetailsRepository). The reviews card's "View All Reviews"
// opens the Ratings & Reviews screen for the course, Free Preview opens the
// player and Enroll Now the checkout.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../../my_course/widgets/my_course_status_bar.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details.dart';
import '../repositories/data_repository.dart';
import '../widgets/course_details_bottom_bar.dart';
import '../widgets/course_details_certificate.dart';
import '../widgets/course_details_chapters_card.dart';
import '../widgets/course_details_cover.dart';
import '../widgets/course_details_instructor_card.dart';
import '../widgets/course_details_outcomes_card.dart';
import '../widgets/course_details_reviews_card.dart';
import '../widgets/course_details_stats_card.dart';
import '../widgets/course_details_summary_card.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  static const CourseDetailsRepository _repository = CourseDetailsRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The course card that was tapped; the default only covers opening the
    // route without one.
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    final course = arguments is HomeCourse ? arguments : null;
    final details = _repository.getCourseDetails(course);
    // Dark status bar icons over the bright strip (light ones in dark mode,
    // where that strip is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          bottomNavigationBar: CourseDetailsBottomBar(course: course),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const MyCourseStatusBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: HomeContentWidth(
                    child: _CourseDetailsBody(
                      details: details,
                      favoriteKey: course?.favoriteKey ?? details.title,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// The cover with the cards laid over its bottom edge.
class _CourseDetailsBody extends StatelessWidget {
  const _CourseDetailsBody({required this.details, required this.favoriteKey});

  final CourseDetails details;
  final String favoriteKey;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // A square the width of the content, or shorter on a short screen.
        final coverHeight = ScreenSize.coverHeight(
          context,
          constraints.maxWidth,
        );

        return Stack(
          children: [
            CourseDetailsCover(
              imageAsset: details.imageAsset,
              height: coverHeight,
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                top: coverHeight - CourseDetailsConstants.coverOverlap,
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.all(
                  ThemeConstants.spacing16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: ThemeConstants.spacing12,
                  children: [
                    FadeSlideIn(
                      child: CourseDetailsSummaryCard(
                        details: details,
                        favoriteKey: favoriteKey,
                      ),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsStatsCard(details: details),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsInstructorCard(
                        instructor: details.instructor,
                      ),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsChaptersCard(
                        chapters: details.chapters,
                        durationHours: details.durationHours,
                      ),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsCertificate(
                        title: details.certificateTitle,
                      ),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsOutcomesCard(
                        outcomes: details.outcomes,
                        requirements: details.requirements,
                      ),
                    ),
                    FadeSlideIn(
                      child: CourseDetailsReviewsCard(
                        rating: details.rating,
                        reviewsCount: details.reviewsCount,
                        ratingBars: details.ratingBars,
                        reviews: details.reviews,
                        onViewAll: () => Get.toNamed(
                          AppRoutes.ratingsReviews,
                          arguments: details,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
