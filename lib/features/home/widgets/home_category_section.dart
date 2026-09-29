// ────────────────────────────────────────────────────────────────
// HomeCategorySection
// White panel: "Start your learning" heading > 3x2 category grid >
// page-dot indicator (static — Figma shows no other pages to jump to)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import '../models/home_category.dart';
import 'home_section.dart';
import 'home_svg_icon.dart';

class HomeCategorySection extends StatelessWidget {
  const HomeCategorySection({super.key, required this.categories});

  final List<HomeCategory> categories;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      title: LabelKeys.homeCategoryHeading.tr,
      onViewAll: () => Get.toNamed(AppRoutes.allCategories),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          _CategoryGrid(categories: categories),
          const _PageIndicator(),
        ],
      ),
    );
  }
}

// A tile's title can be as narrow as one word (e.g. "Business Management" →
// "Management" alone), and Figma's own 12/12 gap+padding leaves that word
// almost no room to spare on its own 390-wide canvas. On a narrower phone
// the row shrinks below what the longest word needs and Flutter falls back
// to splitting it mid-word ("Managemen" / "t"). So the longest word
// actually in use is measured and the gap/padding are scaled down together
// — never past what that word needs — instead of forcing Figma's exact
// numbers on every screen.
class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.categories});

  final List<HomeCategory> categories;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;
    final direction = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        double longestWordWidth = 0;
        for (final category in categories) {
          for (final word in category.name.split(' ')) {
            final width = (TextPainter(
              text: TextSpan(text: word, style: style),
              textDirection: direction,
              textScaler: textScaler,
            )..layout()).width;
            if (width > longestWordWidth) longestWordWidth = width;
          }
        }

        // contentWidth(scale) = rowWidth/columns - scale * (gap*(columns-1)/columns + 2*padding)
        const columns = HomeConstants.categoryColumns;
        const k =
            (HomeConstants.categoryGap * (columns - 1)) / columns +
            2 * HomeConstants.categoryTilePadding;
        final scale =
            ((constraints.maxWidth / columns -
                        longestWordWidth -
                        HomeConstants.categoryWordBuffer) /
                    k)
                .clamp(HomeConstants.categoryMinScale, 1.0);
        final gap = HomeConstants.categoryGap * scale;
        final tilePadding = HomeConstants.categoryTilePadding * scale;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            for (var start = 0; start < categories.length; start += columns)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: gap,
                children: [
                  for (final category in categories.skip(start).take(columns))
                    Expanded(
                      child: _CategoryTile(
                        category: category,
                        padding: tilePadding,
                      ),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.padding});

  final HomeCategory category;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final route = category.route;

    // A tile with no screen yet has no onTap, so it shows no ripple either.
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: route == null ? null : () => Get.toNamed(route),
        child: Padding(
          padding: EdgeInsetsDirectional.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: HomeConstants.categoryTileIconGap,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              HomeSvgIcon(category.iconAsset, size: ThemeConstants.iconSize24),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma shows a 3-dot pager (first dot wide/active) under the grid, with no
// other pages behind it to swipe to — reproduced as static per the design.
class _PageIndicator extends StatelessWidget {
  const _PageIndicator();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final idle = colorScheme.surfaceContainerHigh.withValues(
      alpha: HomeConstants.dotAlpha,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: ThemeConstants.spacing6,
      children: [
        _Dot(
          width: HomeConstants.dotActiveWidth,
          color: colorScheme.onSurface.withValues(
            alpha: HomeConstants.dotAlpha,
          ),
        ),
        _Dot(width: HomeConstants.dotIdleWidth, color: idle),
        _Dot(width: HomeConstants.dotIdleWidth, color: idle),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.width, required this.color});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
      child: SizedBox(width: width, height: HomeConstants.dotHeight),
    );
  }
}
