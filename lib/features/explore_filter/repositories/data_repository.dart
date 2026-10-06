// ────────────────────────────────────────────────────────────────
// ExploreFilterRepository
// Dummy filter data, taken from the Figma design. Swapping in a real API only
// changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../models/explore_filter_category.dart';
import '../models/explore_filter_tab.dart';

class ExploreFilterRepository {
  const ExploreFilterRepository();

  // The Categories tab's cards: Home's category icons, under Figma's names.
  List<ExploreFilterCategory> getCategories() => const [
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'Language Learning',
    ),
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Programing & Coding',
    ),
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'Art & Designing',
    ),
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Artificial Intelligence',
    ),
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Finance Accounting',
    ),
    ExploreFilterCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Business Management',
    ),
  ];

  // The rows of an option tab (every tab but Categories). They are Figma's own
  // wording, repeats and all ("Bellow", the twice-listed range and Duration
  // reusing the level names are in the design).
  List<String> getOptions(ExploreFilterTab tab) => switch (tab) {
    ExploreFilterTab.categories => const [],
    ExploreFilterTab.price => const [
      r'$12,000 And Bellow',
      r'$12,000 to $16,000',
      r'$16,000 to $18,000',
      r'$18,000 to $20,000',
      r'$12,000 to $16,000',
    ],
    ExploreFilterTab.learningLevel => const [
      'Beginner',
      'Intermediate',
      'Advanced',
    ],
    ExploreFilterTab.languages => const [
      'English',
      'Hindi',
      'Spanish',
      'French',
      'Japanese',
    ],
    ExploreFilterTab.duration => const [
      'Beginner',
      'Intermediate',
      'Advanced',
      'Beginner',
    ],
  };
}
