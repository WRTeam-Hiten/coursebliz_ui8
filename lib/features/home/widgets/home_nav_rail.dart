// ────────────────────────────────────────────────────────────────
// HomeNavRail
// The bottom bar's stand-in on a short screen (a phone on its side): the same
// four tabs, stacked down the leading edge so the whole height is left for the
// page. It is as wide as the bar's pill plus its margin, and adds the system
// inset on its own side (a notch) to that width, with its background running
// under it. What a tab does and how it animates is HomeNavItem's.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_nav_item.dart';

class HomeNavRail extends StatelessWidget {
  const HomeNavRail({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final HomeNavTab selected;
  final ValueChanged<HomeNavTab> onSelected;

  // The system inset on the side the rail sits on: the left one in a
  // left-to-right layout, the right one in a right-to-left layout.
  static double sideInset(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    return Directionality.of(context) == TextDirection.rtl
        ? padding.right
        : padding.left;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final padding = MediaQuery.paddingOf(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: BorderDirectional(
          end: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      child: SizedBox(
        width: HomeConstants.navRailWidth + sideInset(context),
        // The tabs sit in the middle of the rail; a screen too short for all
        // four scrolls them instead of overflowing.
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: EdgeInsetsDirectional.only(
              start: sideInset(context),
              top: padding.top,
              bottom: padding.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - padding.top - padding.bottom,
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: ThemeConstants.spacing8,
                  vertical: ThemeConstants.spacing12,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: ThemeConstants.spacing12,
                  children: [
                    for (final tab in HomeNavEntry.all)
                      HomeNavItem(
                        tab: tab,
                        isSelected: tab.tab == selected,
                        onTap: () => onSelected(tab.tab),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
