// ────────────────────────────────────────────────────────────────
// RatingsReviewsScreen
// What "View All Reviews" opens, on Course Details and on the Instructor
// Details About tab: a pinned white top bar above a scrolling page of the
// overall rating, every review and the "No More Reviews" footer, on the
// Primary/Fixed page background. It shows the course or instructor that was
// passed in; an instructor's page also starts with the card for rating them
// (see CourseDetailsScreen and InstructorDetailsAboutTab).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/models/course_details.dart';
import '../../home/widgets/home_content_width.dart';
import '../../instructor_details/models/instructor_details.dart';
import '../../instructor_details/repositories/data_repository.dart';
import '../models/ratings_reviews_content.dart';
import '../widgets/ratings_reviews_list_card.dart';
import '../widgets/ratings_reviews_overall_card.dart';
import '../widgets/ratings_reviews_rate_card.dart';
import '../widgets/ratings_reviews_top_section.dart';

class RatingsReviewsScreen extends StatelessWidget {
  const RatingsReviewsScreen({super.key});

  static const InstructorDetailsRepository _repository =
      InstructorDetailsRepository();

  // The course or instructor whose reviews were opened; the default
  // instructor only covers opening the route without either.
  static RatingsReviewsContent _contentFor(Object? arguments) {
    if (arguments is CourseDetails) {
      return RatingsReviewsContent.fromCourse(arguments);
    }
    return RatingsReviewsContent.fromInstructor(
      arguments is InstructorDetails
          ? arguments
          : _repository.getInstructorDetails(null),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
              const RatingsReviewsTopSection(),
              Expanded(child: _Body(content: _contentFor(ModalRoute.settingsOf(context)?.arguments))),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding all round, the cards and footer 14 apart.
class _Body extends StatelessWidget {
  const _Body({required this.content});

  final RatingsReviewsContent content;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the page scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final instructor = content.instructor;

    return SingleChildScrollView(
      child: HomeContentWidth(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: ThemeConstants.spacing16,
            top: ThemeConstants.spacing16,
            end: ThemeConstants.spacing16,
            bottom: ThemeConstants.spacing16 + bottomInset,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing14,
            children: [
              if (instructor != null)
                FadeSlideIn(
                  child: RatingsReviewsRateCard(instructor: instructor),
                ),
              FadeSlideIn(child: RatingsReviewsOverallCard(content: content)),
              FadeSlideIn(
                child: RatingsReviewsListCard(reviews: content.reviews),
              ),
              const _Footer(),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Footer": the end-of-list note, 16 above and below.
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: ThemeConstants.spacing16,
      ),
      child: Text(
        LabelKeys.ratingsReviewsNoMore.tr,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
