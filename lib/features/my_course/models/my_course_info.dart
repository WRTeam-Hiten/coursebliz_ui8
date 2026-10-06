import '../../course_details/models/course_details.dart';

class MyCourseInfo {
  const MyCourseInfo({
    required this.details,
    required this.durationDays,
    required this.students,
  });

  // What the card opens, and where its image, title and rating come from, so
  // the card and the page behind it always agree.
  final CourseDetails details;
  final int durationDays;
  final int students;

  String get imageAsset => details.imageAsset;
  String get title => details.title;
  double get rating => details.rating;
  int get ratingsCount => details.ratingsCount;
}
