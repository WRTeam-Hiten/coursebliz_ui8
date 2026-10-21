import 'package:flutter/foundation.dart';

/// One card of the filter sheet's Categories tab.
@immutable
class ExploreFilterCategory {
  const ExploreFilterCategory({
    required this.id,
    required this.iconAsset,
    required this.name,
  });

  /// A CategoryIds value: what the filter matches courses by.
  final String id;

  /// The card's icon (an AppAssets path).
  final String iconAsset;

  /// The category's name, as the backend sends it.
  final String name;

  ExploreFilterCategory copyWith({
    String? id,
    String? iconAsset,
    String? name,
  }) => ExploreFilterCategory(
    id: id ?? this.id,
    iconAsset: iconAsset ?? this.iconAsset,
    name: name ?? this.name,
  );

  @override
  bool operator ==(Object other) =>
      other is ExploreFilterCategory &&
      other.id == id &&
      other.iconAsset == iconAsset &&
      other.name == name;

  @override
  int get hashCode => Object.hash(id, iconAsset, name);
}
