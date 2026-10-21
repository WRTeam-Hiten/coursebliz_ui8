import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_streak/models/streak_reward_details.dart';

// A reward the user earned by reaching a goal: a discounted course.
@immutable
class StreakReward {
  const StreakReward({
    required this.imageAsset,
    required this.title,
    required this.discountPercent,
    required this.price,
    required this.originalPrice,
    this.details,
  });

  final String imageAsset;

  // Content from the backend, not a translation key.
  final String title;
  final int discountPercent;
  final double price;
  final double originalPrice;

  // What the reward sheet shows; null when the backend sent no sheet for the
  // reward (its card then shows the demo notice when tapped).
  final StreakRewardDetails? details;

  bool get hasDetails => details != null;

  StreakReward copyWith({
    String? imageAsset,
    String? title,
    int? discountPercent,
    double? price,
    double? originalPrice,
    StreakRewardDetails? details,
  }) => StreakReward(
    imageAsset: imageAsset ?? this.imageAsset,
    title: title ?? this.title,
    discountPercent: discountPercent ?? this.discountPercent,
    price: price ?? this.price,
    originalPrice: originalPrice ?? this.originalPrice,
    details: details ?? this.details,
  );

  @override
  bool operator ==(Object other) =>
      other is StreakReward &&
      other.imageAsset == imageAsset &&
      other.title == title &&
      other.discountPercent == discountPercent &&
      other.price == price &&
      other.originalPrice == originalPrice &&
      other.details == details;

  @override
  int get hashCode => Object.hash(
    imageAsset,
    title,
    discountPercent,
    price,
    originalPrice,
    details,
  );
}
