import 'package:flutter/foundation.dart';

/// What the Profile screen shows of the signed-in learner: who they are, how
/// far along they are, and their streak and rewards.
@immutable
class ProfileUser {
  const ProfileUser({
    required this.name,
    required this.email,
    required this.photoAsset,
    required this.completedCourses,
    required this.totalCourses,
    required this.certificates,
    required this.streakDays,
    required this.rewards,
  });

  final String name;
  final String email;
  final String photoAsset;
  final int completedCourses;
  final int totalCourses;
  final int certificates;
  final int streakDays;
  final int rewards;

  ProfileUser copyWith({
    String? name,
    String? email,
    String? photoAsset,
    int? completedCourses,
    int? totalCourses,
    int? certificates,
    int? streakDays,
    int? rewards,
  }) => ProfileUser(
    name: name ?? this.name,
    email: email ?? this.email,
    photoAsset: photoAsset ?? this.photoAsset,
    completedCourses: completedCourses ?? this.completedCourses,
    totalCourses: totalCourses ?? this.totalCourses,
    certificates: certificates ?? this.certificates,
    streakDays: streakDays ?? this.streakDays,
    rewards: rewards ?? this.rewards,
  );

  @override
  bool operator ==(Object other) =>
      other is ProfileUser &&
      other.name == name &&
      other.email == email &&
      other.photoAsset == photoAsset &&
      other.completedCourses == completedCourses &&
      other.totalCourses == totalCourses &&
      other.certificates == certificates &&
      other.streakDays == streakDays &&
      other.rewards == rewards;

  @override
  int get hashCode => Object.hash(
    name,
    email,
    photoAsset,
    completedCourses,
    totalCourses,
    certificates,
    streakDays,
    rewards,
  );
}
