class MyCourseLesson {
  const MyCourseLesson({
    required this.title,
    required this.duration,
    this.isUpNext = false,
  });

  final String title;
  final String duration;
  final bool isUpNext;
}
