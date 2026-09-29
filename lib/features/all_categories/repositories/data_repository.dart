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
  ];
}
