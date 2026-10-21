import 'package:flutter/foundation.dart';

// What the reward sheet shows for a reward: the course's cover, its rating, its
// title and what claiming it costs. Figma draws a different course and price
// here than on the reward card, so it is its own data, not the card's.
@immutable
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

  StreakRewardDetails copyWith({
    String? imageAsset,
    String? title,
    double? rating,
    int? ratingsCount,
    double? price,
    double? originalPrice,
    int? discountPercent,
  }) => StreakRewardDetails(
    imageAsset: imageAsset ?? this.imageAsset,
    title: title ?? this.title,
    rating: rating ?? this.rating,
    ratingsCount: ratingsCount ?? this.ratingsCount,
    price: price ?? this.price,
    originalPrice: originalPrice ?? this.originalPrice,
    discountPercent: discountPercent ?? this.discountPercent,
  );

  @override
  bool operator ==(Object other) =>
      other is StreakRewardDetails &&
      other.imageAsset == imageAsset &&
      other.title == title &&
      other.rating == rating &&
      other.ratingsCount == ratingsCount &&
      other.price == price &&
      other.originalPrice == originalPrice &&
      other.discountPercent == discountPercent;

  @override
  int get hashCode => Object.hash(
    imageAsset,
    title,
    rating,
    ratingsCount,
    price,
    originalPrice,
    discountPercent,
  );
}
