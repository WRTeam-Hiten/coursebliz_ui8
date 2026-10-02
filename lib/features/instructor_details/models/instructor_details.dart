import '../../course_details/models/course_details_rating_bar.dart';
import '../../course_details/models/course_details_review.dart';
import '../../home/models/home_course.dart';

class InstructorDetails {
  const InstructorDetails({
    required this.coverAsset,
    required this.imageAsset,
    required this.name,
    required this.role,
    required this.rating,
    required this.ratingsCount,
    required this.courses,
    required this.coursesCount,
    required this.studentsCount,
    required this.about,
    required this.skills,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
  });

  final String coverAsset;
  final String imageAsset;
  final String name;
  final String role;
  final double rating;
  final int ratingsCount;

  // The cards of the Courses tab.
  final List<HomeCourse> courses;

  // The About tab's stats; `coursesCount` is the instructor's whole catalogue,
  // of which `courses` lists the ones the tab shows.
  final int coursesCount;
  final int studentsCount;

  // Paragraphs are separated by a blank line.
  final String about;
  final List<String> skills;

  // The full review count; `reviews` holds the ones the About tab pages
  // through, and the Rating & Reviews card previews the first.
  final int reviewsCount;
  final List<CourseDetailsRatingBar> ratingBars;
  final List<CourseDetailsReview> reviews;
}
