// ────────────────────────────────────────────────────────────────
// HomeCategorySection
// White panel with rounded top corners: "Start your learning" heading (View
// All opens All Categories) > the swipeable pages of the category grid with
// their page dots (HomeCategoryPager).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/widgets/home_category_pager.dart';
import 'package:foxora/features/home/widgets/home_section.dart';
import 'package:get/get.dart';

class HomeCategorySection extends StatelessWidget {
  const HomeCategorySection({required this.categories, super.key});

  final List<HomeCategory> categories;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      title: AppStrings.homeCategoryHeading.tr,
      onViewAll: () => Get.toNamed<void>(AppRoutes.allCategories),
      fullBleedChild: true,
      topRadius: AppRadius.xxl,
      child: HomeCategoryPager(categories: categories),
    );
  }
}
