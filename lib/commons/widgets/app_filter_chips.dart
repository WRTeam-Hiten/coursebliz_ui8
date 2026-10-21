// ────────────────────────────────────────────────────────────────
// AppFilterChips
// Figma's row of white pill chips (Figma, Adobe Express, Canva, ...). The
// row scrolls sideways edge to edge — Figma's chips run on past the 358
// container — so it reuses Home's horizontal strip at the chips' 8 gap. The
// screen keeps which chip is picked ([selected]); tapping a chip picks it
// (the inverse surface, as the segmented tabs' selected tab) and tapping it
// again clears it, each reported through [onSelected].
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_horizontal_strip.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A horizontally scrolling row of single-select filter chips.
class AppFilterChips extends StatelessWidget {
  /// Shows a chip per filter with [selected] highlighted.
  const AppFilterChips({
    required this.filters,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// The chip labels (already translated).
  final List<String> filters;

  /// The picked chip's label, if any.
  final String? selected;

  /// Called with the index of the tapped chip.
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return AppHorizontalStrip(
      spacing: AppSpacing.s2,
      children: [
        for (final filter in filters)
          _FilterChip(
            label: filter,
            isSelected: selected == filter,
            onTap: () => onSelected(selected == filter ? null : filter),
          ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final fill = isSelected
        ? colorScheme.inverseSurface
        : colorScheme.surfaceContainerLowest;

    final chip = AppTapTarget(
      child: AppSpringPress.builder(
        pressedScale: AppMotion.pressScaleWide,
        // The ink sits inside the fill, so a tappable chip keeps the exact
        // geometry of a static one.
        child: Material(
          type: MaterialType.transparency,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.s4,
                vertical: AppSpacing.s2,
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isSelected
                      ? colorScheme.onInverseSurface
                      : colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
        // The fill eases between the two states; the press layer follows the
        // finger on top of it every frame.
        builder: (context, pressAmount, ink) => TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: fill),
          duration: AppDurations.selection,
          builder: (context, animatedFill, child) => DecoratedBox(
            decoration: BoxDecoration(
              color: AppSpringPress.pressedFill(
                animatedFill ?? fill,
                pressAmount,
              ),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: child,
          ),
          child: ink,
        ),
      ),
    );

    return Semantics(selected: isSelected, child: chip);
  }
}
