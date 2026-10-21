import 'package:flutter/foundation.dart';

/// One card of the All Categories list.
@immutable
class AllCategory {
  const AllCategory({
    required this.iconAsset,
    required this.name,
    required this.courseCount,
    required this.id,
  });

  /// The card's icon (an AppAssets path).
  final String iconAsset;

  /// The category's name, as the backend sends it.
  final String name;

  /// How many courses the category has.
  final int courseCount;

  /// What the card opens the course listing by (see CategoryIds).
  final String id;

  AllCategory copyWith({
    String? iconAsset,
    String? name,
    int? courseCount,
    String? id,
  }) => AllCategory(
    iconAsset: iconAsset ?? this.iconAsset,
    name: name ?? this.name,
    courseCount: courseCount ?? this.courseCount,
    id: id ?? this.id,
  );

  @override
  bool operator ==(Object other) =>
      other is AllCategory &&
      other.iconAsset == iconAsset &&
      other.name == name &&
      other.courseCount == courseCount &&
      other.id == id;

  @override
  int get hashCode => Object.hash(iconAsset, name, courseCount, id);
}
