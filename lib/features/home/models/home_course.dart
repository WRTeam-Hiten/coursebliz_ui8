class HomeCourse {
  const HomeCourse({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.durationDays,
    required this.students,
    required this.price,
    required this.originalPrice,
  });

  final String imageAsset;
  final String title;
  final double rating;
  final int durationDays;
  final int students;
  final double price;
  final double originalPrice;
}
