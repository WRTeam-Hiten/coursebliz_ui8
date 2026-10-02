// ────────────────────────────────────────────────────────────────
// InstructorDetailsAboutTab
// What the About tab shows under the quick-info card: the stats, the
// introduction, the top skills and the Rating & Reviews card, one under the
// other. The card's "View All Reviews" opens the Ratings & Reviews screen for
// this instructor.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../course_details/widgets/course_details_reviews_card.dart';
import '../models/instructor_details.dart';
import 'instructor_details_about_card.dart';
import 'instructor_details_skills_card.dart';
import 'instructor_details_stats_card.dart';

class InstructorDetailsAboutTab extends StatelessWidget {
  const InstructorDetailsAboutTab({super.key, required this.details});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing16,
      children: [
        InstructorDetailsStatsCard(details: details),
        InstructorDetailsAboutCard(about: details.about),
        InstructorDetailsSkillsCard(skills: details.skills),
        CourseDetailsReviewsCard(
          rating: details.rating,
          reviewsCount: details.reviewsCount,
          ratingBars: details.ratingBars,
          reviews: details.reviews,
          onViewAll: () =>
              Get.toNamed(AppRoutes.ratingsReviews, arguments: details),
        ),
      ],
    );
  }
}
