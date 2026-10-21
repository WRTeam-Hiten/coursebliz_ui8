// ────────────────────────────────────────────────────────────────
// InstructorDetailsAboutTab
// What the About tab shows under the quick-info card: the stats, the
// introduction, the top skills and the Rating & Reviews card, one under the
// other. The card's "View All Reviews" opens the Ratings & Reviews screen for
// this instructor.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_reviews_card.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_about_card.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_skills_card.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_stats_card.dart';

class InstructorDetailsAboutTab extends StatelessWidget {
  const InstructorDetailsAboutTab({required this.details, super.key});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s4,
      children: [
        InstructorDetailsStatsCard(details: details),
        InstructorDetailsAboutCard(about: details.about),
        InstructorDetailsSkillsCard(skills: details.skills),
        AppReviewsCard(
          rating: details.rating,
          reviewsCount: details.reviewsCount,
          ratingBars: details.ratingBars,
          reviews: details.reviews,
          onViewAll: () => AppNavigator.openInstructorReviews(details),
        ),
      ],
    );
  }
}
