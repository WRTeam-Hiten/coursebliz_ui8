// ────────────────────────────────────────────────────────────────
// ExploreFilterTabRail
// Figma's "Filters Tab": the five filter tabs stacked in a 124-wide rail on
// the left of the sheet. The selected tab sits on the brand container color
// under a 1px brand line on its end edge; the others are bare. A tab whose
// filter has a value picked carries a small brand dot after its label. The
// selected look is one highlight that slides to the tab picked, stretching as
// it goes (see AppSpringTabIndicator), rather than a fill fading in on each tab.
// Each tab reads as a button, selected when it is the open one.
// Local state: none (the sheet keeps the open tab).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_tab_indicator.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/explore_filter/constants/explore_filter_constants.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_tab.dart';
import 'package:get/get.dart';

class ExploreFilterTabRail extends StatelessWidget {
  const ExploreFilterTabRail({
    required this.selected,
    super.key,
    this.indicated = const {},
    this.onSelected,
  });

  /// The open tab.
  final ExploreFilterTab selected;

  /// The tabs that show the dot.
  final Set<ExploreFilterTab> indicated;

  /// Told the tapped tab; null leaves the rail as drawn (the tabs do not
  /// respond).
  final ValueChanged<ExploreFilterTab>? onSelected;

  @override
  Widget build(BuildContext context) {
    final onSelected = this.onSelected;

    final colorScheme = Theme.of(context).colorScheme;

    // The highlight goes a little past its tab while it settles, so the rail
    // clips it at its own edge.
    return SizedBox(
      width: ExploreFilterConstants.tabRailWidth,
      child: SingleChildScrollView(
        child: ClipRect(
          child: Stack(
            children: [
              Positioned.fill(
                child: AppSpringTabIndicator(
                  count: ExploreFilterTab.values.length,
                  index: selected.index,
                  axis: Axis.vertical,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      // Figma's on-primary-container is the brand color itself.
                      border: BorderDirectional(
                        end: BorderSide(color: colorScheme.primary),
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final tab in ExploreFilterTab.values)
                    _Tab(
                      label: tab.labelKey.tr,
                      isSelected: tab == selected,
                      isIndicated: indicated.contains(tab),
                      onTap: onSelected == null ? null : () => onSelected(tab),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Filter Tab": 16 padding round the label, on the rail's highlight
// when it is the selected one.
class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.isSelected,
    required this.isIndicated,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isIndicated;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppTapSurface.chip(
      selected: isSelected,
      onTap: onTap,
      child: Padding(
        // Figma's auto layout lets the dot run on into the end padding when
        // the label is long ("Learning level" and its dot reach 119 of
        // the 124), so a tab with a dot gives that padding up.
        padding: EdgeInsetsDirectional.fromSTEB(
          AppSpacing.s4,
          AppSpacing.s4,
          isIndicated ? 0 : AppSpacing.s4,
          AppSpacing.s4,
        ),
        // The highlight divides the rail into equal tabs, so each label
        // stays on one line and scales down at a large text size.
        child: Row(
          spacing: AppSpacing.s3,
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
            if (isIndicated) const _Indicator(),
          ],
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
      duration: AppDurations.selection,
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
