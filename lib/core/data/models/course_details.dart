import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_details_chapter.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';

@immutable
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

  final Instructor instructor;
  final int durationHours;
  final List<CourseDetailsChapter> chapters;
  final String certificateTitle;
  final List<String> outcomes;
  final List<String> requirements;

  // The full review count; `reviews` holds the ones the Ratings & Reviews
  // screen lists, and the Course Details card previews the first.
  final int reviewsCount;
  final List<RatingBar> ratingBars;
  final List<Review> reviews;

  // These details wearing `course`'s own card: its image, title, rating and
  // prices over this one's content. For a course that has no details of its
  // own, so what it opens still reads as that course.
  CourseDetails forCourse(Course course) => CourseDetails(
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

  CourseDetails copyWith({
    String? imageAsset,
    String? title,
    double? rating,
    int? ratingsCount,
    double? price,
    double? originalPrice,
    String? description,
    String? category,
    int? milestones,
    int? lectures,
    String? level,
    Instructor? instructor,
    int? durationHours,
    List<CourseDetailsChapter>? chapters,
    String? certificateTitle,
    List<String>? outcomes,
    List<String>? requirements,
    int? reviewsCount,
    List<RatingBar>? ratingBars,
    List<Review>? reviews,
  }) => CourseDetails(
    imageAsset: imageAsset ?? this.imageAsset,
    title: title ?? this.title,
    rating: rating ?? this.rating,
    ratingsCount: ratingsCount ?? this.ratingsCount,
    price: price ?? this.price,
    originalPrice: originalPrice ?? this.originalPrice,
    description: description ?? this.description,
    category: category ?? this.category,
    milestones: milestones ?? this.milestones,
    lectures: lectures ?? this.lectures,
    level: level ?? this.level,
    instructor: instructor ?? this.instructor,
    durationHours: durationHours ?? this.durationHours,
    chapters: chapters ?? this.chapters,
    certificateTitle: certificateTitle ?? this.certificateTitle,
    outcomes: outcomes ?? this.outcomes,
    requirements: requirements ?? this.requirements,
    reviewsCount: reviewsCount ?? this.reviewsCount,
    ratingBars: ratingBars ?? this.ratingBars,
    reviews: reviews ?? this.reviews,
  );

  @override
  bool operator ==(Object other) =>
      other is CourseDetails &&
      other.imageAsset == imageAsset &&
      other.title == title &&
      other.rating == rating &&
      other.ratingsCount == ratingsCount &&
      other.price == price &&
      other.originalPrice == originalPrice &&
      other.description == description &&
      other.category == category &&
      other.milestones == milestones &&
      other.lectures == lectures &&
      other.level == level &&
      other.instructor == instructor &&
      other.durationHours == durationHours &&
      listEquals(other.chapters, chapters) &&
      other.certificateTitle == certificateTitle &&
      listEquals(other.outcomes, outcomes) &&
      listEquals(other.requirements, requirements) &&
      other.reviewsCount == reviewsCount &&
      listEquals(other.ratingBars, ratingBars) &&
      listEquals(other.reviews, reviews);

  @override
  int get hashCode => Object.hash(
    imageAsset,
    title,
    rating,
    ratingsCount,
    price,
    originalPrice,
    description,
    category,
    milestones,
    lectures,
    level,
    instructor,
    durationHours,
    Object.hashAll(chapters),
    certificateTitle,
    Object.hashAll(outcomes),
    Object.hashAll(requirements),
    reviewsCount,
    Object.hashAll(ratingBars),
    Object.hashAll(reviews),
  );
}
