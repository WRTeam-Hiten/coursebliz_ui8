// ────────────────────────────────────────────────────────────────
// CourseInfoScreen
// What the course card on My Course's Course Info tab opens: a pinned white
// top bar above a scrolling page of the course's cover and its cards —
// summary, stats, outcomes, rating & reviews — on the Primary/Fixed page
// background. It shows the course that was passed in (the same details the
// card is drawn from), so the page always matches the card; the cards are
// Course Details', minus its price, like button, instructor, chapters,
// certificate and bottom bar. The reviews card's "View All Reviews" opens the
// Ratings & Reviews screen for the course.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../course_details/constants/course_details_constants.dart';
import '../../course_details/models/course_details.dart';
import '../../course_details/repositories/data_repository.dart';
import '../../course_details/widgets/course_details_outcomes_card.dart';
import '../../course_details/widgets/course_details_reviews_card.dart';
import '../../course_details/widgets/course_details_stats_card.dart';
import '../../course_details/widgets/course_details_summary_card.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/course_info_constants.dart';
import '../widgets/course_info_cover.dart';
import '../widgets/course_info_top_section.dart';

class CourseInfoScreen extends StatelessWidget {
  const CourseInfoScreen({super.key});

  static const CourseDetailsRepository _repository = CourseDetailsRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The course whose card was tapped; the default only covers opening the
    // route without one.
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    final details = arguments is CourseDetails
        ? arguments
        : _repository.getCourseDetails(null);
    // Dark status bar icons over the white top bar (light ones in dark mode,
    // where that bar is dark).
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
              const CourseInfoTopSection(),
              Expanded(child: _Body(details: details)),
            ],
          ),
        ),
      ),
    );
  }
}

// The cover with the cards laid over its bottom edge, as on Course Details.
class _Body extends StatelessWidget {
  const _Body({required this.details});

  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the page scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      child: HomeContentWidth(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final coverHeight = ScreenSize.coverHeight(
              context,
              constraints.maxWidth / CourseInfoConstants.coverAspectRatio,
            );

            return Stack(
              children: [
                CourseInfoCover(
                  imageAsset: details.imageAsset,
                  height: coverHeight,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: coverHeight - CourseDetailsConstants.coverOverlap,
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: ThemeConstants.spacing16,
                      top: ThemeConstants.spacing16,
                      end: ThemeConstants.spacing16,
                      bottom: ThemeConstants.spacing16 + bottomInset,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: ThemeConstants.spacing12,
                      children: [
                        FadeSlideIn(
                          child: CourseDetailsSummaryCard(
                            details: details,
                            hasPrice: false,
                          ),
                        ),
                        FadeSlideIn(
                          child: CourseDetailsStatsCard(details: details),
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
        ),
      ),
    );
  }
}
