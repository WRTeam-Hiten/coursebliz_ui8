class HomeCategory {
  const HomeCategory({required this.iconAsset, required this.name, this.route});

  final String iconAsset;
  final String name;

  // Screen the tile opens; null for a category that has no screen yet.
  final String? route;
}
