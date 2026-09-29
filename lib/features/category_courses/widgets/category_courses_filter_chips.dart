// ────────────────────────────────────────────────────────────────
// CategoryCoursesFilterChips
// Figma's row of white pill chips (Figma, Adobe Express, Canva, ...). The
// row scrolls sideways edge to edge — Figma's chips run on past the 358
// container — so it reuses Home's horizontal strip at the chips' 8 gap. All
// chips are drawn in the same default state; none is selected.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_horizontal_strip.dart';

class CategoryCoursesFilterChips extends StatelessWidget {
  const CategoryCoursesFilterChips({super.key, required this.filters});

  final List<String> filters;

  @override
  Widget build(BuildContext context) {
    return HomeHorizontalStrip(
      spacing: ThemeConstants.spacing8,
      children: [for (final filter in filters) _FilterChip(label: filter)],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
          vertical: ThemeConstants.spacing8,
        ),
        child: Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(color: colorScheme.onSurface),
        ),
      ),
    );
  }
}
