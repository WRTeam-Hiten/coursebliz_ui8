// ────────────────────────────────────────────────────────────────
// HomeCategoryPage
// One page of the category grid: `categoryRows` rows of `categoryColumns`
// tiles. The rows share the page's height equally, and a row's tiles stretch
// to it; the pager makes every page as tall as the tallest, so every tile of
// every page is as tall as the longest name needs (two lines in Figma). A
// short last row keeps its tiles at the column width, and a missing row
// leaves its space empty.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/widgets/home_category_tile.dart';

class HomeCategoryPage extends StatelessWidget {
  const HomeCategoryPage({
    required this.categories,
    required this.gap,
    required this.tilePadding,
    super.key,
  });

  /// At most `categoriesPerPage` categories, in reading order.
  final List<HomeCategory> categories;

  /// The space between two tiles of a row.
  final double gap;

  /// The space inside each tile, round its name and icon.
  final double tilePadding;

  @override
  Widget build(BuildContext context) {
    const columns = HomeConstants.categoryColumns;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3,
      children: [
        for (var row = 0; row < HomeConstants.categoryRows; row++)
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: [
                for (var column = 0; column < columns; column++)
                  Expanded(
                    child: row * columns + column < categories.length
                        ? HomeCategoryTile(
                            category: categories[row * columns + column],
                            padding: tilePadding,
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
