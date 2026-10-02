import '../../course_details/models/course_details.dart';
import '../../course_details/models/course_details_rating_bar.dart';
import '../../course_details/models/course_details_review.dart';
import '../../instructor_details/models/instructor_details.dart';

// What the Ratings & Reviews screen lists: the overall score, its star
// breakdown and the reviews. A course's reviews stand alone; an instructor's
// also come with the card for rating that instructor, so `instructor` is set
// only for those.
class RatingsReviewsContent {
  const RatingsReviewsContent({
    required this.rating,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
    this.instructor,
  });

  RatingsReviewsContent.fromCourse(CourseDetails course)
    : rating = course.rating,
      reviewsCount = course.reviewsCount,
      ratingBars = course.ratingBars,
      reviews = course.reviews,
      instructor = null;

  RatingsReviewsContent.fromInstructor(InstructorDetails this.instructor)
    : rating = instructor.rating,
      reviewsCount = instructor.reviewsCount,
      ratingBars = instructor.ratingBars,
      reviews = instructor.reviews;

  final double rating;
  final int reviewsCount;
  final List<CourseDetailsRatingBar> ratingBars;
  final List<CourseDetailsReview> reviews;
  final InstructorDetails? instructor;
}
