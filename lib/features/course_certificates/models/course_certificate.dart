import 'package:flutter/foundation.dart';

// A certificate the learner earns by finishing a course.
@immutable
class CourseCertificate {
  const CourseCertificate({required this.title});

  // What the certificate certifies the learner as ("Advance UI/UX Figma
  // Designer").
  final String title;

  CourseCertificate copyWith({String? title}) =>
      CourseCertificate(title: title ?? this.title);

  @override
  bool operator ==(Object other) =>
      other is CourseCertificate && other.title == title;

  @override
  int get hashCode => title.hashCode;
}
