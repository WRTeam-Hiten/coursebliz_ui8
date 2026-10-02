import '../../home/models/home_course.dart';

class InstructorDetails {
  const InstructorDetails({
    required this.coverAsset,
    required this.imageAsset,
    required this.name,
    required this.role,
    required this.rating,
    required this.ratingsCount,
    required this.courses,
  });

  final String coverAsset;
  final String imageAsset;
  final String name;
  final String role;
  final double rating;
  final int ratingsCount;
  final List<HomeCourse> courses;
}
