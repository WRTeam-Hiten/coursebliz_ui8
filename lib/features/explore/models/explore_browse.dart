import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';

/// What the Explore tab shows before anything is searched or filtered: the
/// "Most Recommended" strip and the category section under it.
@immutable
class ExploreBrowse {
  const ExploreBrowse({required this.recommended, required this.listing});

  /// The "Most Recommended" strip's courses, in display order.
  final List<Course> recommended;

  /// The category section under the strip, with its filter chips.
  final CategoryListing listing;

  ExploreBrowse copyWith({
    List<Course>? recommended,
    CategoryListing? listing,
  }) => ExploreBrowse(
    recommended: recommended ?? this.recommended,
    listing: listing ?? this.listing,
  );

  @override
  bool operator ==(Object other) =>
      other is ExploreBrowse &&
      listEquals(other.recommended, recommended) &&
      other.listing == listing;

  @override
  int get hashCode => Object.hash(Object.hashAll(recommended), listing);
}
