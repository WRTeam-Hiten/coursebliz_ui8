class HomeInstructor {
  const HomeInstructor({
    required this.imageAsset,
    required this.name,
    required this.role,
    required this.rating,
    required this.courses,
    required this.students,
  });

  final String imageAsset;
  final String name;
  final String role;
  final double rating;
  final int courses;
  final int students;
}
