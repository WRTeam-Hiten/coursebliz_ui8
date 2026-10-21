// ────────────────────────────────────────────────────────────────
// AppSegmentedTabs
// Figma's "Free Preview" tab strip: equal tabs on a low-surface pill, the
// selected one filled with the inverse surface. Drawn static, as in Figma,
// unless `onSelected` is given, which makes each tab tappable. The fill is one
// highlight that slides to the tab picked (see AppSpringTabIndicator), stretching
// as it goes, while the two labels change color on their own spring.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_tab_indicator.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/spring_animation.dart';

/// A pill of equal tabs with a sliding selection.
class AppSegmentedTabs extends StatefulWidget {
  /// Shows a tab per label with [selectedIndex] selected.
  const AppSegmentedTabs({
    required this.labels,
    required this.selectedIndex,
    super.key,
    this.onSelected,
  });

  /// The tab labels (already translated).
  final List<String> labels;

  /// The selected tab.
  final int selectedIndex;

  /// Called with the tapped tab's index; null leaves the strip display-only.
  final ValueChanged<int>? onSelected;

  @override
  State<AppSegmentedTabs> createState() => _SegmentedTabsState();
}

class _SegmentedTabsState extends State<AppSegmentedTabs>
    with TickerProviderStateMixin {
  // One per tab: 1 while it is the selected tab, 0 otherwise, so a label's
  // color runs on its own spring beside the highlight that slides under it.
  late List<AnimationController> _selection = _createSelection();

  List<AnimationController> _createSelection() => [
    for (var i = 0; i < widget.labels.length; i++)
      AnimationController.unbounded(
        vsync: this,
        value: i == widget.selectedIndex ? 1 : 0,
      ),
  ];

  @override
  void didUpdateWidget(AppSegmentedTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.labels.length != oldWidget.labels.length) {
      for (final controller in _selection) {
        controller.dispose();
      }
      _selection = _createSelection();
      return;
    }
    if (widget.selectedIndex == oldWidget.selectedIndex) return;

    final still = MediaQuery.disableAnimationsOf(context);
    for (final (index, controller) in _selection.indexed) {
      final target = index == widget.selectedIndex ? 1.0 : 0.0;
      if (index != widget.selectedIndex && index != oldWidget.selectedIndex) {
        continue;
      }
      if (still) {
        controller.value = target;
      } else {
        unawaited(controller.springTo(target, SpringConstants.effectsDefault));
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _selection) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final onSelected = widget.onSelected;
    final radius = BorderRadius.circular(AppRadius.md);

    // The highlight goes a little past its tab while it settles, so the strip
    // clips it at its own rounded edge.
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.mdPlus),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.mdPlus),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.s1),
          child: Stack(
            children: [
              Positioned.fill(
                child: AppSpringTabIndicator(
                  count: widget.labels.length,
                  index: widget.selectedIndex,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.inverseSurface,
                      borderRadius: radius,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (final (index, label) in widget.labels.indexed)
                    Expanded(
                      child: _Tab(
                        label: label,
                        isSelected: index == widget.selectedIndex,
                        selection: _selection[index],
                        radius: radius,
                        onTap: onSelected == null
                            ? null
                            : () => onSelected(index),
                      ),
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

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.isSelected,
    required this.selection,
    required this.radius,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final Animation<double> selection;
  final BorderRadius radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // The tab is only the ripple and the label: the fill under it is the
    // strip's one sliding highlight.
    return Semantics(
      selected: isSelected,
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          // Figma pads each tab 16 a side around a label that fills the rest,
          // so the label is centered in its share of the strip. Only a small
          // gap is kept here, and a label that still does not fit (a narrow
          // phone, a large text size) scales down instead of being cut off.
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s1,
              vertical: AppSpacing.s3,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: AnimatedBuilder(
                animation: selection,
                builder: (context, _) => Text(
                  label,
                  maxLines: 1,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Color.lerp(
                      colorScheme.onSurface,
                      colorScheme.onInverseSurface,
                      selection.value.clamp(0.0, 1.0),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
