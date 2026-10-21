import 'package:flutter/foundation.dart';

@immutable
class Instructor {
  const Instructor({
    required this.imageAsset,
    required this.name,
    required this.role,
    required this.rating,
    required this.courses,
    required this.students,
  });

  final String imageAsset;
  final String name;
  final String role;
  final double rating;
  final int courses;
  final int students;

  Instructor copyWith({
    String? imageAsset,
    String? name,
    String? role,
    double? rating,
    int? courses,
    int? students,
  }) => Instructor(
    imageAsset: imageAsset ?? this.imageAsset,
    name: name ?? this.name,
    role: role ?? this.role,
    rating: rating ?? this.rating,
    courses: courses ?? this.courses,
    students: students ?? this.students,
  );

  @override
  bool operator ==(Object other) =>
      other is Instructor &&
      other.imageAsset == imageAsset &&
      other.name == name &&
      other.role == role &&
      other.rating == rating &&
      other.courses == courses &&
      other.students == students;

  @override
  int get hashCode =>
      Object.hash(imageAsset, name, role, rating, courses, students);
}
