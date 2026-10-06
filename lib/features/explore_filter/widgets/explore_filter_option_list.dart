// ────────────────────────────────────────────────────────────────
// ExploreFilterOptionList
// The option tabs' "Tab View" (Price, Learning level, Duration, Languages):
// one "Filter Value" row per option. A single-choice tab ends each row with a
// round radio, a multi-select one (Languages) with a tick box. The picked rows
// take a soft brand gradient and a filled radio / box.
//
// Options are told apart by position, not by text: Figma lists some of them
// twice.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';

class ExploreFilterOptionList extends StatelessWidget {
  const ExploreFilterOptionList({
    super.key,
    required this.options,
    required this.selected,
    required this.multiSelect,
    required this.onTapped,
  });

  final List<String> options;

  // The positions of the picked options.
  final Set<int> selected;
  final bool multiSelect;
  final ValueChanged<int> onTapped;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < options.length; i++)
          _OptionRow(
            label: options[i],
            selected: selected.contains(i),
            multiSelect: multiSelect,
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
    required this.selected,
    required this.multiSelect,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool multiSelect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      inMutuallyExclusiveGroup: !multiSelect,
      checked: selected,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: selected ? 1.0 : 0.0),
        duration: ThemeConstants.selectionDuration,
        builder: (context, selectedAmount, child) {
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                colors: [
                  colorScheme.surfaceBright.withValues(alpha: selectedAmount),
                  colorScheme.primaryContainer.withValues(
                    alpha: selectedAmount,
                  ),
                ],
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
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing16,
              ),
              child: Row(
                spacing: ThemeConstants.spacing10,
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  if (multiSelect)
                    _Check(selected: selected)
                  else
                    _Radio(selected: selected),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Radio": the exported grey ring / filled brand disc, which swap with
// a short cross-fade.
class _Radio extends StatelessWidget {
  const _Radio({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: ThemeConstants.selectionDuration,
      child: HomeSvgIcon(
        selected
            ? AssetsConstants.checkoutRadioSelected
            : AssetsConstants.checkoutRadio,
        key: ValueKey(selected),
        size: ThemeConstants.iconSize24,
      ),
    );
  }
}

// Figma's "Check": a 24 round box with the 18 tick centered in it (the box's
// 6 padding is smaller than the tick, which Figma lets spill). Ticked, the
// box is the brand color and the tick the brand container; otherwise the box
// is the plain container and the tick dark. Both fade between the two.
class _Check extends StatelessWidget {
  const _Check({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: ThemeConstants.selectionDuration,
      width: ThemeConstants.iconSize24,
      height: ThemeConstants.iconSize24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? colorScheme.primary : colorScheme.surfaceContainer,
      ),
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(
          end: selected ? colorScheme.primaryContainer : colorScheme.onSurface,
        ),
        duration: ThemeConstants.selectionDuration,
        builder: (context, tickColor, _) => HomeSvgIcon(
          AssetsConstants.exploreFilterCheck,
          size: ThemeConstants.iconSize18,
          color: tickColor,
        ),
      ),
    );
  }
}
