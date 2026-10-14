// ────────────────────────────────────────────────────────────────
// InstructorDetailsRepository
// Dummy instructor profile, taken from the Figma design. Swapping in a real
// API only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/course_ids.dart';
import '../../all_instructors/models/all_instructor.dart';
import '../../course_details/models/course_details_rating_bar.dart';
import '../../course_details/models/course_details_review.dart';
import '../../home/models/home_course.dart';
import '../../home/models/home_instructor.dart';
import '../models/instructor_details.dart';

class InstructorDetailsRepository {
  const InstructorDetailsRepository();

  // The card that was tapped lends its preview image, photo, name and rating;
  // the rest is Figma's profile. The defaults are Figma's own values, for
  // opening the route without a card.
  InstructorDetails getInstructorDetails(AllInstructor? instructor) => _details(
    coverAsset:
        instructor?.previewAsset ?? AssetsConstants.allInstructorsPreview2,
    imageAsset: instructor?.imageAsset ?? AssetsConstants.homeInstructor1,
    name: instructor?.name ?? 'Mark Kevinson',
    rating: instructor?.rating ?? 4.5,
  );

  // An instructor card on Home or Course Details has no preview image of its
  // own, so the profile opens on Figma's.
  InstructorDetails getInstructorDetailsFor(HomeInstructor instructor) =>
      _details(
        coverAsset: AssetsConstants.allInstructorsPreview2,
        imageAsset: instructor.imageAsset,
        name: instructor.name,
        rating: instructor.rating,
      );

  InstructorDetails _details({
    required String coverAsset,
    required String imageAsset,
    required String name,
    required double rating,
  }) => InstructorDetails(
    coverAsset: coverAsset,
    imageAsset: imageAsset,
    name: name,
    role: 'Data Analytics and Cyber Security Head IBM and Google',
    rating: rating,
    ratingsCount: 1200,
    courses: const [
      HomeCourse(
        imageAsset: AssetsConstants.homeCourseIllustrations,
        id: CourseIds.basicIllustrationsDesign,
        title: 'Basic of Illustrations Design | Crash-Course',
        rating: 4.5,
        durationDays: 12,
        students: 12300,
        price: 39.99,
        originalPrice: 60.99,
      ),
      HomeCourse(
        imageAsset: AssetsConstants.homeCourseFigma,
        id: CourseIds.basicFigmaDesign,
        title: 'Basic of Figma Design | Crash-Course',
        rating: 4.5,
        durationDays: 12,
        students: 12300,
        price: 39.99,
        originalPrice: 60.99,
      ),
      HomeCourse(
        imageAsset: AssetsConstants.homeCourseLogo,
        id: CourseIds.basicLogoDesign,
        title: 'Basic of Logo Design | Crash-Course',
        rating: 4.5,
        durationDays: 12,
        students: 12300,
        price: 39.99,
        originalPrice: 60.99,
      ),
    ],
    coursesCount: 12,
    studentsCount: 12500,
    about:
        'I am the Ultimate Teacher for Figma Advance understanding of '
        'Designers to understand the core design engineering and '
        'phycology fundamentals\n\n'
        'This Course brings you lots of advance skils tip tricks and '
        'master stroke',
    skills: const [
      'Advance UI/UX',
      'Branding and product Design',
      'Native iOS Development (Swift UI)',
    ],
    reviewsCount: 1256,
    ratingBars: const [
      CourseDetailsRatingBar(stars: 5, percent: 90, fill: 0.9),
      CourseDetailsRatingBar(stars: 4, percent: 70, fill: 0.78),
      CourseDetailsRatingBar(stars: 3, percent: 34, fill: 0.3),
      CourseDetailsRatingBar(stars: 2, percent: 52, fill: 0.59),
      CourseDetailsRatingBar(stars: 1, percent: 47, fill: 0.47),
    ],
    reviews: const [
      CourseDetailsReview(
        reviewerName: 'Smith Johnson',
        avatarAsset: AssetsConstants.courseDetailsReviewer,
        daysAgo: 9,
        rating: 4,
        comment: "Such a great course I've attended ever",
      ),
      CourseDetailsReview(
        reviewerName: 'Henna Garfield',
        avatarAsset: AssetsConstants.ratingsReviewsReviewer2,
        daysAgo: 12,
        rating: 3,
        comment: 'Clear explanations and very practical examples',
      ),
      CourseDetailsReview(
        reviewerName: 'Neena Maximoff',
        avatarAsset: AssetsConstants.ratingsReviewsReviewer3,
        daysAgo: 30,
        rating: 4,
        comment: 'Nice instructor to learn figma from',
      ),
    ],
  );
}
