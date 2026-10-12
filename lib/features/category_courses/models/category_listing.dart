import '../../home/models/home_course.dart';

// What one category's course listing shows: its title, its filter chips and
// its course cards.
class CategoryListing {
  const CategoryListing({
    required this.title,
    required this.filters,
    required this.courses,
  });

  final String title;
  final List<String> filters;
  final List<HomeCourse> courses;
}
