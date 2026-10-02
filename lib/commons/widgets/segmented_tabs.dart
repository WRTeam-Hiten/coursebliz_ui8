// ────────────────────────────────────────────────────────────────
// SegmentedTabs
// Figma's "Free Preview" tab strip: equal tabs on a low-surface pill, the
// selected one filled with the inverse surface. Drawn static, as in Figma,
// unless `onSelected` is given, which makes each tab tappable.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';

class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;

  // Called with the tapped tab's index; null leaves the strip display-only.
  final ValueChanged<int>? onSelected;

  @override
  Widget build(BuildContext context) {
    final onSelected = this.onSelected;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing4),
        child: Row(
          children: [
            for (final (index, label) in labels.indexed)
              Expanded(
                child: _Tab(
                  label: label,
                  isSelected: index == selectedIndex,
                  onTap: onSelected == null ? null : () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.isSelected, this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(
      isSelected ? ThemeConstants.radius12 : ThemeConstants.radius8,
    );

    // The tab is the Material itself, so the fill, the radius and the ripple
    // all live on one surface, and a change of selection eases between the two
    // looks.
    return Semantics(
      selected: isSelected,
      child: Material(
        color: isSelected ? colorScheme.inverseSurface : Colors.transparent,
        borderRadius: radius,
        animationDuration: ThemeConstants.selectionDuration,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          // Figma pads each tab 16 a side around a label that fills the rest,
          // so the label is centered in its share of the strip. Only a small
          // gap is kept here, and a label that still does not fit (a narrow
          // phone, a large text size) scales down instead of being cut off.
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing4,
              vertical: ThemeConstants.spacing12,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: TweenAnimationBuilder<Color?>(
                tween: ColorTween(
                  end: isSelected
                      ? colorScheme.onInverseSurface
                      : colorScheme.onSurface,
                ),
                duration: ThemeConstants.selectionDuration,
                builder: (context, color, _) => Text(
                  label,
                  maxLines: 1,
                  style: theme.textTheme.labelLarge?.copyWith(color: color),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
