import 'package:flutter/foundation.dart';

@immutable
class InstructorSummary {
  const InstructorSummary({
    required this.previewAsset,
    required this.imageAsset,
    required this.name,
    required this.role,
    required this.about,
    required this.rating,
    required this.courses,
    required this.students,
  });

  final String previewAsset;
  final String imageAsset;
  final String name;
  final String role;
  final String about;
  final double rating;
  final int courses;
  final int students;

  InstructorSummary copyWith({
    String? previewAsset,
    String? imageAsset,
    String? name,
    String? role,
    String? about,
    double? rating,
    int? courses,
    int? students,
  }) => InstructorSummary(
    previewAsset: previewAsset ?? this.previewAsset,
    imageAsset: imageAsset ?? this.imageAsset,
    name: name ?? this.name,
    role: role ?? this.role,
    about: about ?? this.about,
    rating: rating ?? this.rating,
    courses: courses ?? this.courses,
    students: students ?? this.students,
  );

  @override
  bool operator ==(Object other) =>
      other is InstructorSummary &&
      other.previewAsset == previewAsset &&
      other.imageAsset == imageAsset &&
      other.name == name &&
      other.role == role &&
      other.about == about &&
      other.rating == rating &&
      other.courses == courses &&
      other.students == students;

  @override
  int get hashCode => Object.hash(
    previewAsset,
    imageAsset,
    name,
    role,
    about,
    rating,
    courses,
    students,
  );
}
