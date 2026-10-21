import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';

@immutable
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
  final List<Course> courses;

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
  final List<RatingBar> ratingBars;
  final List<Review> reviews;

  InstructorDetails copyWith({
    String? coverAsset,
    String? imageAsset,
    String? name,
    String? role,
    double? rating,
    int? ratingsCount,
    List<Course>? courses,
    int? coursesCount,
    int? studentsCount,
    String? about,
    List<String>? skills,
    int? reviewsCount,
    List<RatingBar>? ratingBars,
    List<Review>? reviews,
  }) => InstructorDetails(
    coverAsset: coverAsset ?? this.coverAsset,
    imageAsset: imageAsset ?? this.imageAsset,
    name: name ?? this.name,
    role: role ?? this.role,
    rating: rating ?? this.rating,
    ratingsCount: ratingsCount ?? this.ratingsCount,
    courses: courses ?? this.courses,
    coursesCount: coursesCount ?? this.coursesCount,
    studentsCount: studentsCount ?? this.studentsCount,
    about: about ?? this.about,
    skills: skills ?? this.skills,
    reviewsCount: reviewsCount ?? this.reviewsCount,
    ratingBars: ratingBars ?? this.ratingBars,
    reviews: reviews ?? this.reviews,
  );

  @override
  bool operator ==(Object other) =>
      other is InstructorDetails &&
      other.coverAsset == coverAsset &&
      other.imageAsset == imageAsset &&
      other.name == name &&
      other.role == role &&
      other.rating == rating &&
      other.ratingsCount == ratingsCount &&
      listEquals(other.courses, courses) &&
      other.coursesCount == coursesCount &&
      other.studentsCount == studentsCount &&
      other.about == about &&
      listEquals(other.skills, skills) &&
      other.reviewsCount == reviewsCount &&
      listEquals(other.ratingBars, ratingBars) &&
      listEquals(other.reviews, reviews);

  @override
  int get hashCode => Object.hash(
    coverAsset,
    imageAsset,
    name,
    role,
    rating,
    ratingsCount,
    Object.hashAll(courses),
    coursesCount,
    studentsCount,
    about,
    Object.hashAll(skills),
    reviewsCount,
    Object.hashAll(ratingBars),
    Object.hashAll(reviews),
  );
}
