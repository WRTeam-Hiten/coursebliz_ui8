// The fixed choices of the filter sheet's Price, Learning level and Duration
// tabs, top to bottom. Each knows its translated label and which courses it
// takes in.
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

// How much a course expects the learner to know already.
enum CourseLevel {
  beginner(AppStrings.exploreFilterLevelBeginner),
  intermediate(AppStrings.exploreFilterLevelIntermediate),
  advanced(AppStrings.exploreFilterLevelAdvanced);

  const CourseLevel(this.labelKey);

  final String labelKey;

  String get label => labelKey.tr;
}

// A band of course prices, from [min] (included) up to [max] (left out); a
// null bound is open.
enum PriceRange {
  under25(max: 25),
  from25To40(min: 25, max: 40),
  from40To55(min: 40, max: 55),
  from55(min: 55);

  const PriceRange({this.min, this.max});

  final double? min;
  final double? max;

  bool contains(double price) {
    final min = this.min;
    final max = this.max;
    return (min == null || price >= min) && (max == null || price < max);
  }

  String get label {
    final min = this.min;
    final max = this.max;
    if (min == null) {
      return AppStrings.exploreFilterPriceUnder.trParams({
        'price': _amount(max!),
      });
    }
    if (max == null) {
      return AppStrings.exploreFilterPriceOver.trParams({
        'price': _amount(min),
      });
    }
    return AppStrings.exploreFilterPriceBetween.trParams({
      'min': _amount(min),
      'max': _amount(max),
    });
  }

  // The bounds are whole amounts, so they go without the cents ("$25").
  static String _amount(double value) =>
      AppStrings.priceFormat.trParams({'amount': value.toStringAsFixed(0)});
}

// A band of course lengths in days, from [minDays] (included) up to [maxDays]
// (left out); a null bound is open.
enum DurationRange {
  underWeek(AppStrings.exploreFilterDurationUnderWeek, maxDays: 7),
  oneToTwoWeeks(
    AppStrings.exploreFilterDurationOneToTwoWeeks,
    minDays: 7,
    maxDays: 15,
  ),
  twoToFourWeeks(
    AppStrings.exploreFilterDurationTwoToFourWeeks,
    minDays: 15,
    maxDays: 29,
  ),
  overFourWeeks(AppStrings.exploreFilterDurationOverFourWeeks, minDays: 29);

  const DurationRange(this.labelKey, {this.minDays, this.maxDays});

  final String labelKey;
  final int? minDays;
  final int? maxDays;

  String get label => labelKey.tr;

  bool contains(int days) {
    final minDays = this.minDays;
    final maxDays = this.maxDays;
    return (minDays == null || days >= minDays) &&
        (maxDays == null || days < maxDays);
  }
}
