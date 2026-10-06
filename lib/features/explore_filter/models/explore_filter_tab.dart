import '../../../core/constants/label_keys.dart';

// The tabs of the filter sheet's left rail, top to bottom.
enum ExploreFilterTab {
  categories(LabelKeys.exploreFilterTabCategories, multiSelect: true),
  price(LabelKeys.exploreFilterTabPrice),
  learningLevel(LabelKeys.exploreFilterTabLearningLevel),
  languages(LabelKeys.exploreFilterTabLanguages, multiSelect: true),
  duration(LabelKeys.exploreFilterTabDuration);

  const ExploreFilterTab(this.labelKey, {this.multiSelect = false});

  final String labelKey;

  // Whether several options can be ticked at once (the others take one).
  final bool multiSelect;
}
