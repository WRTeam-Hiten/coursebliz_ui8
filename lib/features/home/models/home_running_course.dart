class HomeChapter {
  const HomeChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.isActive,
  });

  final String title;
  final int lectures;
  final int assessments;
  final bool isActive;
}

class HomeRunningCourse {
  const HomeRunningCourse({
    required this.imageAsset,
    required this.title,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
    required this.chapters,
  });

  final String imageAsset;
  final String title;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;
  final List<HomeChapter> chapters;
}
