class CourseDetailsReview {
  const CourseDetailsReview({
    required this.reviewerName,
    required this.avatarAsset,
    required this.daysAgo,
    required this.rating,
    required this.comment,
  });

  final String reviewerName;
  final String avatarAsset;
  final int daysAgo;

  // Whole stars, 1 to 5.
  final int rating;
  final String comment;
}
