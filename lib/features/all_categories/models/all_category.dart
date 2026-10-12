class AllCategory {
  const AllCategory({
    required this.iconAsset,
    required this.name,
    required this.courseCount,
    required this.id,
  });

  final String iconAsset;
  final String name;
  final int courseCount;

  // What the item opens the course listing by (see CategoryIds).
  final String id;
}
