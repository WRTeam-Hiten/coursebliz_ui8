// ────────────────────────────────────────────────────────────────
// InstructorDetailsData
// The demo instructor profiles InstructorDetailsRepository serves: the part of
// each profile the instructor cards do not carry, keyed by name.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/course_ids.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';

abstract final class InstructorDetailsData {
  /// The profile shown when Instructor Details is opened without a card, and
  /// for a name without a profile.
  static const String defaultName = 'Mark Kevinson';

  /// Each instructor's profile, by name.
  static const Map<String, InstructorProfile> profiles = {
    'Mark Kevinson': InstructorProfile(
      role: 'Data Analytics and Cyber Security Head IBM and Google',
      ratingsCount: 1640,
      courseIds: [CourseIds.advanceUxDesign, CourseIds.basicFigmaDesign],
      about:
          'I teach Figma and UX the way product teams use them, from the '
          'core design engineering to the psychology behind every screen\n\n'
          'My courses are packed with real projects, shortcuts and the '
          'habits I picked up across ten years of shipping products',
      skills: [
        'Advance UI/UX',
        'Branding and Product Design',
        'Native iOS Development (SwiftUI)',
      ],
      reviewsCount: 1180,
      ratingBars: [
        RatingBar(stars: 5, percent: 78, fill: 0.78),
        RatingBar(stars: 4, percent: 15, fill: 0.15),
        RatingBar(stars: 3, percent: 4, fill: 0.04),
        RatingBar(stars: 2, percent: 2, fill: 0.02),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Arjun Mehta',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 3,
          rating: 5,
          comment: 'Explains the why behind every design decision',
        ),
        Review(
          reviewerName: 'Henna Garfield',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 11,
          rating: 4,
          comment: 'Clear explanations and very practical examples',
        ),
        Review(
          reviewerName: 'Neena Maximoff',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 26,
          rating: 5,
          comment: 'Nice instructor to learn Figma from',
        ),
      ],
    ),
    'Dr. Smith Johnsen': InstructorProfile(
      role: 'Bio Tech & Mechanical Engineer | Oxford University',
      ratingsCount: 940,
      courseIds: [
        CourseIds.basicIllustrationsDesign,
        CourseIds.graphicsAssetsDesign,
        CourseIds.basicLogoDesign,
        CourseIds.advanceGraphicDesign,
      ],
      about:
          'I turn years of lab and studio work into friendly courses on '
          'illustration, graphics and logo design\n\n'
          'Every lesson ends with something you made yourself, so your '
          'portfolio grows while you learn',
      skills: [
        'Illustration and Sketching',
        'Brand and Logo Design',
        'Adobe Illustrator',
      ],
      reviewsCount: 612,
      ratingBars: [
        RatingBar(stars: 5, percent: 66, fill: 0.66),
        RatingBar(stars: 4, percent: 23, fill: 0.23),
        RatingBar(stars: 3, percent: 7, fill: 0.07),
        RatingBar(stars: 2, percent: 3, fill: 0.03),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Grace Hall',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 5,
          rating: 5,
          comment: 'Patient teacher with lovely examples',
        ),
        Review(
          reviewerName: 'Tomás Rivera',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 17,
          rating: 4,
          comment: 'Great feedback on my logo assignment',
        ),
        Review(
          reviewerName: 'Sophia Turner',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 34,
          rating: 4,
          comment: 'Perfect for beginners, very easy to follow',
        ),
      ],
    ),
    'Daniel Okafor': InstructorProfile(
      role: 'Senior Product Designer | Design Mentor at Adobe',
      ratingsCount: 1310,
      courseIds: [CourseIds.productDesignBasics],
      about:
          'I help designers think like product people, from the first user '
          'interview to a polished, tested interface\n\n'
          'Expect real case studies, honest critique and a process you can '
          'reuse on every project',
      skills: [
        'Product Strategy',
        'User Research and Testing',
        'Design Systems',
      ],
      reviewsCount: 874,
      ratingBars: [
        RatingBar(stars: 5, percent: 84, fill: 0.84),
        RatingBar(stars: 4, percent: 11, fill: 0.11),
        RatingBar(stars: 3, percent: 3, fill: 0.03),
        RatingBar(stars: 2, percent: 1, fill: 0.01),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Noah Bennett',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 6,
          rating: 5,
          comment: 'Finally a course that connects research to design',
        ),
        Review(
          reviewerName: 'Ava Mitchell',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 13,
          rating: 5,
          comment: 'His critique sessions are worth the price alone',
        ),
        Review(
          reviewerName: 'Leila Haddad',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 29,
          rating: 4,
          comment: 'Practical, structured and easy to apply at work',
        ),
      ],
    ),
  };
}

// The part of an instructor's profile the cards do not carry.
class InstructorProfile {
  const InstructorProfile({
    required this.role,
    required this.ratingsCount,
    required this.courseIds,
    required this.about,
    required this.skills,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
  });

  final String role;
  final int ratingsCount;
  final List<String> courseIds;
  final String about;
  final List<String> skills;
  final int reviewsCount;
  final List<RatingBar> ratingBars;
  final List<Review> reviews;
}
