// ────────────────────────────────────────────────────────────────
// ExploreFilterCategoryGrid
// The Categories tab's "Tab View": the category cards two to a row, 12 apart,
// each row as tall as its taller card (the first one at least Figma's 91).
// Several cards can be picked at once.
//
// Figma draws no picked card, so a picked one borrows the sheet's own picked
// look (as the selected tab has): the brand container fill under a 1px brand
// outline.
//
// The cards pop in one after another as the grid appears (see SpringPopIn).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/spring_pop_in.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/explore_filter_constants.dart';
import '../models/explore_filter_category.dart';

class ExploreFilterCategoryGrid extends StatelessWidget {
  const ExploreFilterCategoryGrid({
    super.key,
    required this.categories,
    required this.selected,
    required this.onTapped,
  });

  final List<ExploreFilterCategory> categories;

  // The positions of the picked cards.
  final Set<int> selected;
  final ValueChanged<int> onTapped;

  static const int _columns = 2;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: ThemeConstants.spacing12,
      children: [
        for (var first = 0; first < categories.length; first += _columns)
          ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: first == 0
                  ? ExploreFilterConstants.categoryFirstRowHeight
                  : 0,
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: ThemeConstants.spacing12,
                children: [
                  for (var i = first; i < first + _columns; i++)
                    Expanded(
                      // A last, odd card keeps its column width.
                      child: i < categories.length
                          ? SpringPopIn(
                              child: _Card(
                                category: categories[i],
                                selected: selected.contains(i),
                                onTap: () => onTapped(i),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// Figma's "Category Item": the name at the top, the icon at the bottom end,
// 11 apart, on the low surface container with 12 of padding. The picked look
// fades in; its outline is drawn inside the card (a DecoratedBox border) so
// no layout moves with it.
class _Card extends StatelessWidget {
  const _Card({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final ExploreFilterCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(ThemeConstants.radius14);

    return Semantics(
      checked: selected,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: selected ? 1.0 : 0.0),
        duration: ThemeConstants.selectionDuration,
        builder: (context, selectedAmount, child) {
          return DecoratedBox(
            decoration: BoxDecoration(
              color: Color.lerp(
                colorScheme.surfaceContainerLow,
                colorScheme.primaryContainer,
                selectedAmount,
              ),
              borderRadius: radius,
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: selectedAmount),
              ),
            ),
            child: child,
          );
        },
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing12,
              ),
              child: Column(
                spacing: ExploreFilterConstants.categoryCardGap,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Text(
                        category.name,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: HomeSvgIcon(
                      category.iconAsset,
                      size: ThemeConstants.iconSize24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
