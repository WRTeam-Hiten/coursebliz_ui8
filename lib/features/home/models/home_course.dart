class HomeCourse {
  const HomeCourse({
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.durationDays,
    required this.students,
    required this.price,
    required this.originalPrice,
    this.id,
    this.isEnrolled = false,
  });

  final String imageAsset;
  final String title;
  final double rating;
  final int durationDays;
  final int students;
  final double price;
  final double originalPrice;

  // Only the courses that open their own Course Details carry one (see
  // CourseIds); the rest of the dummy lists have no details behind them yet.
  final String? id;

  // A course the user already has: its card shows a play button and View Course
  // where the others show the like button and Enroll Now.
  final bool isEnrolled;

  // What the favorites are kept by: the same course on two cards (Home and
  // Explore, or a card and its Course Details) is one favorite.
  String get favoriteKey => id ?? title;
}
