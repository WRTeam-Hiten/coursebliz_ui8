class MyCourseInfo {
  const MyCourseInfo({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.ratingsCount,
    required this.durationDays,
    required this.students,
  });

  final String imageAsset;
  final String title;
  final double rating;
  final int ratingsCount;
  final int durationDays;
  final int students;
}
