// ────────────────────────────────────────────────────────────────
// ExploreFilterOptionList
// The option tabs' "Tab View" (Price, Learning level, Duration, Languages):
// one "Filter Value" row per option. A single-choice tab ends each row with a
// round radio, a multi-select one (Languages) with a tick box. The picked rows
// take a soft brand gradient and a filled radio / box. Options are told
// apart by their position in the list. A short fixed list (at most five
// rows), so it is a Column.
// Local state: none (the sheet keeps the picks).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class ExploreFilterOptionList extends StatelessWidget {
  const ExploreFilterOptionList({
    required this.options,
    required this.selected,
    required this.isMultiSelect,
    required this.onTapped,
    super.key,
  });

  /// The rows' labels, already translated.
  final List<String> options;

  /// The positions of the picked options.
  final Set<int> selected;

  /// Whether rows tick (several at once) rather than pick one.
  final bool isMultiSelect;

  /// Told the position of the tapped row.
  final ValueChanged<int> onTapped;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < options.length; i++)
          _OptionRow(
            label: options[i],
            isSelected: selected.contains(i),
            isMultiSelect: isMultiSelect,
            onTap: () => onTapped(i),
          ),
      ],
    );
  }
}

// Figma's "Filter Value": 16 padding round the label and the 24 radio or box,
// 10 apart (56 high). The picked look fades in; the gradient runs from the
// sheet color to the brand container along the reading direction.
class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.isSelected,
    required this.isMultiSelect,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isMultiSelect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final row = Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          if (isMultiSelect)
            _Check(isSelected: isSelected)
          else
            _Radio(isSelected: isSelected),
        ],
      ),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(end: isSelected ? 1.0 : 0.0),
      duration: AppDurations.selection,
      builder: (context, selectedAmount, child) {
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.centerStart,
              end: AlignmentDirectional.centerEnd,
              colors: [
                colorScheme.surfaceBright.withValues(alpha: selectedAmount),
                colorScheme.primaryContainer.withValues(alpha: selectedAmount),
              ],
            ),
          ),
          child: child,
        );
      },
      child: isMultiSelect
          ? AppTapSurface.check(
              selected: isSelected,
              onTap: onTap,
              child: row,
            )
          : AppTapSurface.radio(
              selected: isSelected,
              onTap: onTap,
              child: row,
            ),
    );
  }
}

// Figma's "Radio": the exported grey ring / filled brand disc, which swap with
// a short cross-fade.
class _Radio extends StatelessWidget {
  const _Radio({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppDurations.selection,
      child: AppIcon(
        isSelected ? AppAssets.checkoutRadioSelected : AppAssets.checkoutRadio,
        key: ValueKey(isSelected),
        size: AppIconSize.s24,
      ),
    );
  }
}

// Figma's "Check": a 24 round box with the 18 tick centered in it (the box's
// 6 padding is smaller than the tick, which Figma lets spill). Ticked, the
// box is the brand color and the tick the brand container; otherwise the box
// is the plain container and the tick dark. Both fade between the two.
class _Check extends StatelessWidget {
  const _Check({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: AppDurations.selection,
      width: AppIconSize.s24,
      height: AppIconSize.s24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? colorScheme.primary : colorScheme.surfaceContainer,
      ),
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(
          end: isSelected
              ? colorScheme.primaryContainer
              : colorScheme.onSurface,
        ),
        duration: AppDurations.selection,
        builder: (context, tickColor, _) => AppIcon(
          AppAssets.exploreFilterCheck,
          size: AppIconSize.s18,
          color: tickColor,
        ),
      ),
    );
  }
}
