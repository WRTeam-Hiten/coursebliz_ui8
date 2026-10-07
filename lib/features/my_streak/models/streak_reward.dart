// A reward the user earned by reaching a goal: a discounted course.
class StreakReward {
  const StreakReward({
    required this.imageAsset,
    required this.title,
    required this.discountPercent,
    required this.price,
    required this.originalPrice,
  });

  final String imageAsset;

  // Content from the backend, not a translation key.
  final String title;
  final int discountPercent;
  final double price;
  final double originalPrice;
}
