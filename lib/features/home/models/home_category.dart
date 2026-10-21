import 'package:flutter/foundation.dart';

/// One tile of Home's category grid.
@immutable
class HomeCategory {
  const HomeCategory({
    required this.iconAsset,
    required this.name,
    required this.id,
  });

  final String iconAsset;
  final String name;

  /// What the tile opens the course listing by (see CategoryIds).
  final String id;

  HomeCategory copyWith({String? iconAsset, String? name, String? id}) =>
      HomeCategory(
        iconAsset: iconAsset ?? this.iconAsset,
        name: name ?? this.name,
        id: id ?? this.id,
      );

  @override
  bool operator ==(Object other) =>
      other is HomeCategory &&
      other.iconAsset == iconAsset &&
      other.name == name &&
      other.id == id;

  @override
  int get hashCode => Object.hash(iconAsset, name, id);
}
