// One row of the star breakdown ("5 ▬▬▬ 90%").
class CourseDetailsRatingBar {
  const CourseDetailsRatingBar({
    required this.stars,
    required this.percent,
    required this.fill,
  });

  final int stars;
  final int percent;

  // Share of the track painted (0 to 1). Figma draws the bars independently
  // of the percentages beside them, so it is its own value.
  final double fill;
}
