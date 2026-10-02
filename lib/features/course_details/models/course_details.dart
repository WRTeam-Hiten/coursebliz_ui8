import '../../home/models/home_instructor.dart';
import 'course_details_chapter.dart';
import 'course_details_rating_bar.dart';
import 'course_details_review.dart';

class CourseDetails {
  const CourseDetails({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.ratingsCount,
    required this.price,
    required this.originalPrice,
    required this.description,
    required this.category,
    required this.milestones,
    required this.lectures,
    required this.level,
    required this.instructor,
    required this.durationHours,
    required this.chapters,
    required this.certificateTitle,
    required this.outcomes,
    required this.reviewsCount,
    required this.ratingBars,
    required this.reviews,
  });

  final String imageAsset;
  final String title;
  final double rating;
  final int ratingsCount;
  final double price;
  final double originalPrice;

  // Paragraphs are separated by a blank line.
  final String description;
  final String category;

  // The stats card's counts; its chapter count is `chapters.length`.
  final int milestones;
  final int lectures;
  final String level;

  final HomeInstructor instructor;
  final int durationHours;
  final List<CourseDetailsChapter> chapters;
  final String certificateTitle;
  final List<String> outcomes;

  // The full review count; `reviews` holds the ones the Ratings & Reviews
  // screen lists, and the Course Details card previews the first.
  final int reviewsCount;
  final List<CourseDetailsRatingBar> ratingBars;
  final List<CourseDetailsReview> reviews;
}
