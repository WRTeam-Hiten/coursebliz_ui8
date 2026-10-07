import 'streak_reward_details.dart';

// A reward the user earned by reaching a goal: a discounted course.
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

  // What the reward sheet shows; null while Figma draws none for the reward
  // (its card then does nothing when tapped).
  final StreakRewardDetails? details;
}
