import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_learning/models/my_learning_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_course_action.dart';

/// A course on the Completed tab, with the next step its card offers.
@immutable
class MyLearningCompletedCourse {
  const MyLearningCompletedCourse({
    required this.course,
    required this.action,
    required this.iconAsset,
    required this.iconLabel,
  });

  final MyLearningCourse course;
  final MyLearningCourseAction action;

  /// The icon on the square button beside the action.
  final String iconAsset;

  /// The square button's screen-reader label: an AppStrings key.
  final String iconLabel;

  MyLearningCompletedCourse copyWith({
    MyLearningCourse? course,
    MyLearningCourseAction? action,
    String? iconAsset,
    String? iconLabel,
  }) => MyLearningCompletedCourse(
    course: course ?? this.course,
    action: action ?? this.action,
    iconAsset: iconAsset ?? this.iconAsset,
    iconLabel: iconLabel ?? this.iconLabel,
  );

  @override
  bool operator ==(Object other) =>
      other is MyLearningCompletedCourse &&
      other.course == course &&
      other.action == action &&
      other.iconAsset == iconAsset &&
      other.iconLabel == iconLabel;

  @override
  int get hashCode => Object.hash(course, action, iconAsset, iconLabel);
}
