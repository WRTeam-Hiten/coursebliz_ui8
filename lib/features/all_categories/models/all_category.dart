class AllCategory {
  const AllCategory({
    required this.iconAsset,
    required this.name,
    required this.courseCount,
    this.route,
  });

  final String iconAsset;
  final String name;
  final int courseCount;

  // Screen the item opens; null for a category that has no screen yet.
  final String? route;
}
