// ────────────────────────────────────────────────────────────────
// AllCategoriesRepository
// Demo category data, taken from the Figma design. Swapping in a real API
// only changes this file; the method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/all_categories/models/all_category.dart';

class AllCategoriesRepository {
  const AllCategoriesRepository();

  /// Every category with its course count, in display order, after the
  /// network delay (AppDelays.network). A real API throws when the list
  /// cannot be loaded.
  Future<List<AllCategory>> fetchCategories() async {
    await Future<void>.delayed(AppDelays.network);
    return _categories;
  }

  static const List<AllCategory> _categories = [
    AllCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'Languages',
      courseCount: 16,
      id: CategoryIds.languageLearning,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Programming & Coding',
      courseCount: 24,
      id: CategoryIds.programmingCoding,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'Art & Designing',
      courseCount: 21,
      id: CategoryIds.artDesign,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Artificial Intelligence',
      courseCount: 13,
      id: CategoryIds.artificialIntelligence,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Finance Accounting',
      courseCount: 12,
      id: CategoryIds.financeAccounting,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Business Management',
      courseCount: 18,
      id: CategoryIds.businessManagement,
    ),
    // The same pages 2 and 3 as Home's category grid, so "View All" lists
    // every category the grid pages through.
    AllCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Data Science',
      courseCount: 9,
      id: CategoryIds.dataScience,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Web & Mobile Apps',
      courseCount: 14,
      id: CategoryIds.webMobileApps,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'UI & UX Design',
      courseCount: 10,
      id: CategoryIds.uiUxDesign,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Digital Marketing',
      courseCount: 11,
      id: CategoryIds.digitalMarketing,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Stock Trading',
      courseCount: 8,
      id: CategoryIds.stockTrading,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'Spoken English',
      courseCount: 13,
      id: CategoryIds.spokenEnglish,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Machine Learning',
      courseCount: 7,
      id: CategoryIds.machineLearning,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Game Coding',
      courseCount: 6,
      id: CategoryIds.gameCoding,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'Photo & Video',
      courseCount: 17,
      id: CategoryIds.photoVideo,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Sales & Startups',
      courseCount: 5,
      id: CategoryIds.salesStartups,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Personal Finance',
      courseCount: 11,
      id: CategoryIds.personalFinance,
    ),
    AllCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'World Languages',
      courseCount: 15,
      id: CategoryIds.worldLanguages,
    ),
  ];
}
