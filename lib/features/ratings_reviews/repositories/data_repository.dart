// ────────────────────────────────────────────────────────────────
// RatingsReviewsRepository
// The reviews behind a course's or an instructor's "View All Reviews". The
// demo reads them from the details the screen was opened with; a real API
// would fetch the full review list by the course's or instructor's id here,
// and the methods would keep returning the same model.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/features/ratings_reviews/models/ratings_reviews_content.dart';

class RatingsReviewsRepository {
  const RatingsReviewsRepository();

  /// The overall rating, star breakdown and reviews of [course], after the
  /// network delay (AppDelays.network). A real API throws when they cannot
  /// be loaded.
  Future<RatingsReviewsContent> fetchCourseReviews(
    CourseDetails course,
  ) async {
    await Future<void>.delayed(AppDelays.network);
    return RatingsReviewsContent.fromCourse(course);
  }

  /// The overall rating, star breakdown and reviews of [instructor], with
  /// the instructor for the rating card, after the network delay. A real API
  /// throws when they cannot be loaded.
  Future<RatingsReviewsContent> fetchInstructorReviews(
    InstructorDetails instructor,
  ) async {
    await Future<void>.delayed(AppDelays.network);
    return RatingsReviewsContent.fromInstructor(instructor);
  }
}
