// ────────────────────────────────────────────────────────────────
// ExploreFilterTabRail
// Figma's "Filters Tab": the five filter tabs stacked in a 124-wide rail on
// the left of the sheet. The selected tab sits on the brand container color
// under a 1px brand line on its end edge; the others are bare. A tab whose
// filter has a value picked carries a small brand dot after its label.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/explore_filter_constants.dart';
import '../models/explore_filter_tab.dart';

class ExploreFilterTabRail extends StatelessWidget {
  const ExploreFilterTabRail({
    super.key,
    required this.selected,
    this.indicated = const {},
    this.onSelected,
  });

  final ExploreFilterTab selected;

  // The tabs that show the dot.
  final Set<ExploreFilterTab> indicated;

  // Null leaves the rail as drawn (the tabs do not respond).
  final ValueChanged<ExploreFilterTab>? onSelected;

  @override
  Widget build(BuildContext context) {
    final onSelected = this.onSelected;

    return SizedBox(
      width: ExploreFilterConstants.tabRailWidth,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final tab in ExploreFilterTab.values)
              _Tab(
                label: tab.labelKey.tr,
                selected: tab == selected,
                indicated: indicated.contains(tab),
                onTap: onSelected == null ? null : () => onSelected(tab),
              ),
          ],
        ),
      ),
    );
  }
}

// Figma's "Filter Tab": 16 padding round the label. The selected look fades
// in rather than switching, and its line is drawn inside the tab (a
// DecoratedBox border, as Figma's stroke is) so no layout moves with it.
class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.selected,
    required this.indicated,
    this.onTap,
  });

  final String label;
  final bool selected;
  final bool indicated;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(end: selected ? 1.0 : 0.0),
      duration: ThemeConstants.selectionDuration,
      builder: (context, selectedAmount, child) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(
              alpha: selectedAmount,
            ),
            // Figma's on-primary-container is the brand color itself.
            border: BorderDirectional(
              end: BorderSide(
                color: colorScheme.primary.withValues(alpha: selectedAmount),
              ),
            ),
          ),
          child: child,
        );
      },
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            // Figma's auto layout lets the dot run on into the end padding when
            // the label is long ("Learning level" and its dot reach 119 of
            // the 124), so a tab with a dot gives that padding up.
            padding: EdgeInsetsDirectional.fromSTEB(
              ThemeConstants.spacing16,
              ThemeConstants.spacing16,
              indicated ? 0 : ThemeConstants.spacing16,
              ThemeConstants.spacing16,
            ),
            // The label stays on one line, as in Figma: at a large text size it
            // scales down to fit instead.
            child: Row(
              spacing: ThemeConstants.spacing12,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                if (indicated) const _Indicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Indicator": an 8px brand circle that grows in when it appears.
class _Indicator extends StatelessWidget {
  const _Indicator();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ThemeConstants.selectionDuration,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.primary,
        ),
        child: const SizedBox.square(
          dimension: ExploreFilterConstants.tabIndicatorSize,
        ),
      ),
    );
  }
}
