import 'package:flutter/foundation.dart';

/// The signed-in learner as Home's header shows them.
@immutable
class HomeUser {
  const HomeUser({
    required this.name,
    required this.avatarAsset,
    required this.streakDays,
  });

  final String name;
  final String avatarAsset;

  /// Days in a row the learner has studied, shown on the streak chip.
  final int streakDays;

  HomeUser copyWith({String? name, String? avatarAsset, int? streakDays}) =>
      HomeUser(
        name: name ?? this.name,
        avatarAsset: avatarAsset ?? this.avatarAsset,
        streakDays: streakDays ?? this.streakDays,
      );

  @override
  bool operator ==(Object other) =>
      other is HomeUser &&
      other.name == name &&
      other.avatarAsset == avatarAsset &&
      other.streakDays == streakDays;

  @override
  int get hashCode => Object.hash(name, avatarAsset, streakDays);
}
