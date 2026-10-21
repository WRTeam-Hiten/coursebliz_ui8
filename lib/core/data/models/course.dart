import 'package:flutter/foundation.dart';

@immutable
class Course {
  const Course({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.durationDays,
    required this.students,
    required this.price,
    required this.originalPrice,
    this.id,
    this.isEnrolled = false,
  });

  final String imageAsset;
  final String title;
  final double rating;
  final int durationDays;
  final int students;
  final double price;
  final double originalPrice;

  // Only the courses that open their own Course Details carry one (see
  // CourseIds); the rest of the demo lists have no details of their own.
  final String? id;

  // A course the user already has: its card shows a play button and View Course
  // where the others show the like button and Enroll Now.
  final bool isEnrolled;

  // What the favorites are kept by: the same course on two cards (Home and
  // Explore, or a card and its Course Details) is one favorite.
  String get favoriteKey => id ?? title;

  Course copyWith({
    String? imageAsset,
    String? title,
    double? rating,
    int? durationDays,
    int? students,
    double? price,
    double? originalPrice,
    String? id,
    bool? isEnrolled,
  }) => Course(
    imageAsset: imageAsset ?? this.imageAsset,
    title: title ?? this.title,
    rating: rating ?? this.rating,
    durationDays: durationDays ?? this.durationDays,
    students: students ?? this.students,
    price: price ?? this.price,
    originalPrice: originalPrice ?? this.originalPrice,
    id: id ?? this.id,
    isEnrolled: isEnrolled ?? this.isEnrolled,
  );

  @override
  bool operator ==(Object other) =>
      other is Course &&
      other.imageAsset == imageAsset &&
      other.title == title &&
      other.rating == rating &&
      other.durationDays == durationDays &&
      other.students == students &&
      other.price == price &&
      other.originalPrice == originalPrice &&
      other.id == id &&
      other.isEnrolled == isEnrolled;

  @override
  int get hashCode => Object.hash(
    imageAsset,
    title,
    rating,
    durationDays,
    students,
    price,
    originalPrice,
    id,
    isEnrolled,
  );
}
