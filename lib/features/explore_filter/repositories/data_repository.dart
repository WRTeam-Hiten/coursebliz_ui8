// ────────────────────────────────────────────────────────────────
// ExploreFilterRepository
// Demo filter data: the category cards and languages a course can be picked
// by (the Price, Learning level and Duration bands are fixed enums, see
// course_filter_options.dart). Swapping in a real API only changes this
// file; the method keeps returning the same model.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_category.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_options.dart';

class ExploreFilterRepository {
  const ExploreFilterRepository();

  /// The category cards (Home's category icons, under Figma's names) and the
  /// languages courses are taught in, after the network delay
  /// (AppDelays.network). A real API throws when they cannot be loaded.
  Future<ExploreFilterOptions> fetchOptions() async {
    await Future<void>.delayed(AppDelays.network);
    return const ExploreFilterOptions(
      categories: [
        ExploreFilterCategory(
          id: CategoryIds.languageLearning,
          iconAsset: AppAssets.homeCatLanguage,
          name: 'Language Learning',
        ),
        ExploreFilterCategory(
          id: CategoryIds.programmingCoding,
          iconAsset: AppAssets.homeCatProgramming,
          name: 'Programming & Coding',
        ),
        ExploreFilterCategory(
          id: CategoryIds.artDesign,
          iconAsset: AppAssets.homeCatDesign,
          name: 'Art & Designing',
        ),
        ExploreFilterCategory(
          id: CategoryIds.artificialIntelligence,
          iconAsset: AppAssets.homeCatAi,
          name: 'Artificial Intelligence',
        ),
        ExploreFilterCategory(
          id: CategoryIds.financeAccounting,
          iconAsset: AppAssets.homeCatFinance,
          name: 'Finance Accounting',
        ),
        ExploreFilterCategory(
          id: CategoryIds.businessManagement,
          iconAsset: AppAssets.homeCatBusiness,
          name: 'Business Management',
        ),
      ],
      languages: ['English', 'Hindi', 'Spanish', 'French', 'Japanese'],
    );
  }
}
