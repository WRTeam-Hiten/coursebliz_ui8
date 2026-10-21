import 'package:foxora/core/constants/app_strings.dart';

/// The tabs of the filter sheet's rail, top to bottom.
enum ExploreFilterTab {
  categories(AppStrings.exploreFilterTabCategories, isMultiSelect: true),
  price(AppStrings.exploreFilterTabPrice),
  learningLevel(AppStrings.exploreFilterTabLearningLevel),
  languages(AppStrings.exploreFilterTabLanguages, isMultiSelect: true),
  duration(AppStrings.exploreFilterTabDuration);

  const ExploreFilterTab(this.labelKey, {this.isMultiSelect = false});

  /// The translation key of the tab's label.
  final String labelKey;

  /// Whether several options can be ticked at once (the others take one).
  final bool isMultiSelect;
}
