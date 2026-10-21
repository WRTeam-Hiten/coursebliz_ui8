// One row of the star breakdown ("5 ▬▬▬ 90%").
import 'package:flutter/foundation.dart';

@immutable
class RatingBar {
  const RatingBar({
    required this.stars,
    required this.percent,
    required this.fill,
  });

  final int stars;
  final int percent;

  // Share of the track painted (0 to 1). Figma draws the bars independently
  // of the percentages beside them, so it is its own value.
  final double fill;

  RatingBar copyWith({
    int? stars,
    int? percent,
    double? fill,
  }) => RatingBar(
    stars: stars ?? this.stars,
    percent: percent ?? this.percent,
    fill: fill ?? this.fill,
  );

  @override
  bool operator ==(Object other) =>
      other is RatingBar &&
      other.stars == stars &&
      other.percent == percent &&
      other.fill == fill;

  @override
  int get hashCode => Object.hash(stars, percent, fill);
}
