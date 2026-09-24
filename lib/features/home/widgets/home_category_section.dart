// ────────────────────────────────────────────────────────────────
// HomeCategorySection
// White panel: "Start your learning" heading > 3x2 category grid >
// page-dot indicator (static — Figma shows no other pages to jump to)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import 'home_style.dart';

const _categories = [
  (
    icon: 'assets/images/home_cat_language.svg',
    labelKey: LabelKeys.homeCategoryLanguage,
  ),
  (
    icon: 'assets/images/home_cat_programming.svg',
    labelKey: LabelKeys.homeCategoryProgramming,
  ),
  (
    icon: 'assets/images/home_cat_design.svg',
    labelKey: LabelKeys.homeCategoryDesign,
  ),
  (icon: 'assets/images/home_cat_ai.svg', labelKey: LabelKeys.homeCategoryAi),
  (
    icon: 'assets/images/home_cat_finance.svg',
    labelKey: LabelKeys.homeCategoryFinance,
  ),
  (
    icon: 'assets/images/home_cat_business.svg',
    labelKey: LabelKeys.homeCategoryBusiness,
  ),
];

class HomeCategorySection extends StatelessWidget {
  const HomeCategorySection({super.key});

  // Figma's own tile gap/padding — used as-is once the row is wide enough
  // (see the LayoutBuilder below for why they shrink together on narrower
  // screens rather than staying fixed).
  static const double _figmaGap = 12;
  static const double _figmaTilePadding = 12;
  static const double _minScale = 0.6;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return ColoredBox(
      color: colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeSectionHeading(title: LabelKeys.homeCategoryHeading.tr),
            const SizedBox(height: 14),
            // A tile's title can be as narrow as one word (e.g. "Business
            // Management" → "Management" alone), and Figma's own 12/12
            // gap+padding leaves that word almost no room to spare on its
            // own 390-wide canvas. On a narrower phone the row shrinks
            // below what the longest word needs and Flutter falls back to
            // splitting it mid-word ("Managemen" / "t"). So the longest
            // word actually in use is measured and the gap/padding are
            // scaled down together — never past what that word needs —
            // instead of forcing Figma's exact numbers on every screen.
            LayoutBuilder(
              builder: (context, constraints) {
                final style = HomeTextStyles.labelMedium;
                final direction = Directionality.of(context);
                final textScaler = MediaQuery.textScalerOf(context);
                double longestWordWidth = 0;
                for (final category in _categories) {
                  for (final word in category.labelKey.tr.split(' ')) {
                    final width = (TextPainter(
                      text: TextSpan(text: word, style: style),
                      textDirection: direction,
                      textScaler: textScaler,
                    )..layout()).width;
                    if (width > longestWordWidth) longestWordWidth = width;
                  }
                }
                const buffer = 4.0;
                // contentWidth(scale) = rowWidth/3 - scale * ((2*gap)/3 + 2*padding)
                const k = (2 * _figmaGap) / 3 + 2 * _figmaTilePadding;
                final scale =
                    ((constraints.maxWidth / 3 - longestWordWidth - buffer) / k)
                        .clamp(_minScale, 1.0);
                final gap = _figmaGap * scale;
                final tilePadding = _figmaTilePadding * scale;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (index, item)
                            in _categories.take(3).indexed) ...[
                          if (index > 0) SizedBox(width: gap),
                          Expanded(
                            child: _CategoryTile(
                              item: item,
                              padding: tilePadding,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (index, item)
                            in _categories.skip(3).indexed) ...[
                          if (index > 0) SizedBox(width: gap),
                          Expanded(
                            child: _CategoryTile(
                              item: item,
                              padding: tilePadding,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            const _PageIndicator(),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.item, required this.padding});

  final ({String icon, String labelKey}) item;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              item.labelKey.tr,
              style: HomeTextStyles.labelMedium.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 11),
          HomeSvgIcon(item.icon, size: 24),
        ],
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
    final colorScheme = homeColorScheme(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _Dot(width: 24, color: colorScheme.onSurface.withValues(alpha: 0.8)),
        const SizedBox(width: 6),
        _Dot(
          width: 6,
          color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.8),
        ),
        const SizedBox(width: 6),
        _Dot(
          width: 6,
          color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.8),
        ),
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
    return Container(
      width: width,
      height: 6,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
