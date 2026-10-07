// ────────────────────────────────────────────────────────────────
// AllCategoriesRepository
// Dummy category data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../models/all_category.dart';

class AllCategoriesRepository {
  const AllCategoriesRepository();

  List<AllCategory> getCategories() => const [
    AllCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'Languages',
      courseCount: 12,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Programing & Coding',
      courseCount: 12,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'Art & Designing',
      courseCount: 12,
      route: AppRoutes.categoryCourses,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Artificial Intelligence',
      courseCount: 12,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Finance Accounting',
      courseCount: 12,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Business Management',
      courseCount: 12,
    ),
    // The same pages 2 and 3 as Home's category grid, so "View All" lists
    // every category the grid pages through.
    AllCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Data Science',
      courseCount: 9,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Web & Mobile Apps',
      courseCount: 14,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'UI & UX Design',
      courseCount: 10,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Digital Marketing',
      courseCount: 11,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Stock Trading',
      courseCount: 8,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'Spoken English',
      courseCount: 13,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Machine Learning',
      courseCount: 7,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Game Coding',
      courseCount: 6,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'Photo & Video',
      courseCount: 10,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Sales & Startups',
      courseCount: 9,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Personal Finance',
      courseCount: 11,
    ),
    AllCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'World Languages',
      courseCount: 15,
    ),
  ];
}
