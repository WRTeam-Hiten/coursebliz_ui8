import 'package:flutter/foundation.dart';

@immutable
class Review {
  const Review({
    required this.reviewerName,
    required this.avatarAsset,
    required this.daysAgo,
    required this.rating,
    required this.comment,
  });

  final String reviewerName;
  final String avatarAsset;
  final int daysAgo;

  // Whole stars, 1 to 5.
  final int rating;
  final String comment;

  Review copyWith({
    String? reviewerName,
    String? avatarAsset,
    int? daysAgo,
    int? rating,
    String? comment,
  }) => Review(
    reviewerName: reviewerName ?? this.reviewerName,
    avatarAsset: avatarAsset ?? this.avatarAsset,
    daysAgo: daysAgo ?? this.daysAgo,
    rating: rating ?? this.rating,
    comment: comment ?? this.comment,
  );

  @override
  bool operator ==(Object other) =>
      other is Review &&
      other.reviewerName == reviewerName &&
      other.avatarAsset == avatarAsset &&
      other.daysAgo == daysAgo &&
      other.rating == rating &&
      other.comment == comment;

  @override
  int get hashCode =>
      Object.hash(reviewerName, avatarAsset, daysAgo, rating, comment);
}
