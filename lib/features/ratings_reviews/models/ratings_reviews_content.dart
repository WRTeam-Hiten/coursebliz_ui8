import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';

/// What the Ratings & Reviews screen lists: the overall score, its star
/// breakdown and the reviews. A course's reviews stand alone; an
/// instructor's also come with the card for rating that instructor, so
/// [instructor] is set only for those.
@immutable
class RatingsReviewsContent {
  const RatingsReviewsContent({
    required this.rating,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
    this.instructor,
  });

  /// A course's reviews.
  RatingsReviewsContent.fromCourse(CourseDetails course)
    : rating = course.rating,
      reviewsCount = course.reviewsCount,
      ratingBars = course.ratingBars,
      reviews = course.reviews,
      instructor = null;

  /// An instructor's reviews, with the card for rating them.
  RatingsReviewsContent.fromInstructor(InstructorDetails this.instructor)
    : rating = instructor.rating,
      reviewsCount = instructor.reviewsCount,
      ratingBars = instructor.ratingBars,
      reviews = instructor.reviews;

  final double rating;
  final int reviewsCount;
  final List<RatingBar> ratingBars;
  final List<Review> reviews;

  /// The instructor being reviewed; null for a course's reviews.
  final InstructorDetails? instructor;

  RatingsReviewsContent copyWith({
    double? rating,
    int? reviewsCount,
    List<RatingBar>? ratingBars,
    List<Review>? reviews,
    InstructorDetails? instructor,
  }) => RatingsReviewsContent(
    rating: rating ?? this.rating,
    reviewsCount: reviewsCount ?? this.reviewsCount,
    ratingBars: ratingBars ?? this.ratingBars,
    reviews: reviews ?? this.reviews,
    instructor: instructor ?? this.instructor,
  );

  @override
  bool operator ==(Object other) =>
      other is RatingsReviewsContent &&
      other.rating == rating &&
      other.reviewsCount == reviewsCount &&
      listEquals(other.ratingBars, ratingBars) &&
      listEquals(other.reviews, reviews) &&
      other.instructor == instructor;

  @override
  int get hashCode => Object.hash(
    rating,
    reviewsCount,
    Object.hashAll(ratingBars),
    Object.hashAll(reviews),
    instructor,
  );
}
