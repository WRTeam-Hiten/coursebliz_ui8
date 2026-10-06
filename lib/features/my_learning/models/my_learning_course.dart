// What both tabs' cards show of a course: its thumbnail, title and progress.
class MyLearningCourse {
  const MyLearningCourse({
    required this.imageAsset,
    required this.title,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
  });

  final String imageAsset;
  final String title;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;
}
