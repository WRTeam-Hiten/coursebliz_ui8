// ────────────────────────────────────────────────────────────────
// CategoryCoursesFilterChips
// Figma's row of white pill chips (Figma, Adobe Express, Canva, ...). The
// row scrolls sideways edge to edge — Figma's chips run on past the 358
// container — so it reuses Home's horizontal strip at the chips' 8 gap. All
// chips start in the same default state; tapping one selects it (the inverse
// surface, as the segmented tabs' selected tab) and tapping it again clears it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_horizontal_strip.dart';

class CategoryCoursesFilterChips extends StatefulWidget {
  const CategoryCoursesFilterChips({super.key, required this.filters});

  final List<String> filters;

  @override
  State<CategoryCoursesFilterChips> createState() =>
      _CategoryCoursesFilterChipsState();
}

class _CategoryCoursesFilterChipsState
    extends State<CategoryCoursesFilterChips> {
  // The chip that is selected, if any.
  int? _selected;

  @override
  Widget build(BuildContext context) {
    return HomeHorizontalStrip(
      spacing: ThemeConstants.spacing8,
      children: [
        for (final (index, filter) in widget.filters.indexed)
          _FilterChip(
            label: filter,
            isSelected: _selected == index,
            onTap: () =>
                setState(() => _selected = _selected == index ? null : index),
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

    return SpringPress.builder(
      pressedScale: ThemeConstants.pressScaleWide,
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
              horizontal: ThemeConstants.spacing16,
              vertical: ThemeConstants.spacing8,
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
        duration: ThemeConstants.selectionDuration,
        builder: (context, animatedFill, child) => DecoratedBox(
          decoration: BoxDecoration(
            color: SpringPress.pressedFill(animatedFill ?? fill, pressAmount),
            borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
          ),
          child: child,
        ),
        child: ink,
      ),
    );
  }
}
