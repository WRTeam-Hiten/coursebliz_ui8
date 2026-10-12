class HomeCategory {
  const HomeCategory({
    required this.iconAsset,
    required this.name,
    required this.id,
  });

  final String iconAsset;
  final String name;

  // What the tile opens the course listing by (see CategoryIds).
  final String id;
}
