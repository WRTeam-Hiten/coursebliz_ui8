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
// The cards pop in one after another as the grid appears (see AppSpringPopIn).
//
// Rows of two built by hand rather than a SliverGrid: the six cards fit any
// sheet width at two a row, and each row takes its taller card's height
// (text included), which a grid's fixed cell extent cannot.
// Local state: none (the sheet keeps the picks).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_pop_in.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/explore_filter/constants/explore_filter_constants.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_category.dart';

class ExploreFilterCategoryGrid extends StatelessWidget {
  const ExploreFilterCategoryGrid({
    required this.categories,
    required this.selected,
    required this.onTapped,
    super.key,
  });

  final List<ExploreFilterCategory> categories;

  /// The positions of the picked cards.
  final Set<int> selected;

  /// Told the position of the tapped card.
  final ValueChanged<int> onTapped;

  static const int _columns = 2;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s3,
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
                spacing: AppSpacing.s3,
                children: [
                  for (var i = first; i < first + _columns; i++)
                    Expanded(
                      // A last, odd card keeps its column width.
                      child: i < categories.length
                          ? AppSpringPopIn(
                              child: _Card(
                                category: categories[i],
                                isSelected: selected.contains(i),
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
    required this.isSelected,
    required this.onTap,
  });

  final ExploreFilterCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(AppRadius.mdPlus);

    return TweenAnimationBuilder<double>(
      tween: Tween(end: isSelected ? 1.0 : 0.0),
      duration: AppDurations.selection,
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
      child: AppTapSurface.check(
        selected: isSelected,
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(
            AppSpacing.s3,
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
                child: AppIcon(
                  category.iconAsset,
                  size: AppIconSize.s24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
