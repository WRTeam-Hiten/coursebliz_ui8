import '../../home/models/home_course.dart';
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
    required this.requirements,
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
  final List<String> requirements;

  // The full review count; `reviews` holds the ones the Ratings & Reviews
  // screen lists, and the Course Details card previews the first.
  final int reviewsCount;
  final List<CourseDetailsRatingBar> ratingBars;
  final List<CourseDetailsReview> reviews;

  // These details wearing `course`'s own card: its image, title, rating and
  // prices over this one's content. For a course that has no details of its
  // own yet, so what it opens still reads as that course.
  CourseDetails forCourse(HomeCourse course) => CourseDetails(
    imageAsset: course.imageAsset,
    title: course.title,
    rating: course.rating,
    ratingsCount: ratingsCount,
    price: course.price,
    originalPrice: course.originalPrice,
    description: description,
    category: category,
    milestones: milestones,
    lectures: lectures,
    level: level,
    instructor: instructor,
    durationHours: durationHours,
    chapters: chapters,
    certificateTitle: certificateTitle,
    outcomes: outcomes,
    requirements: requirements,
    reviewsCount: reviewsCount,
    ratingBars: ratingBars,
    reviews: reviews,
  );
}
