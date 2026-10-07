// What the reward sheet shows for a reward: the course's cover, its rating, its
// title and what claiming it costs. Figma draws a different course and price
// here than on the reward card, so it is its own data, not the card's.
class StreakRewardDetails {
  const StreakRewardDetails({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.ratingsCount,
    required this.price,
    required this.originalPrice,
    required this.discountPercent,
  });

  final String imageAsset;

  // Content from the backend, not a translation key.
  final String title;
  final double rating;
  final int ratingsCount;
  final double price;
  final double originalPrice;
  final int discountPercent;
}
