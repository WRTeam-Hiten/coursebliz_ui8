// ────────────────────────────────────────────────────────────────
// HomeNavRail
// The bottom bar's stand-in on a short screen (a phone on its side): the same
// four tabs, stacked down the leading edge so the whole height is left for the
// page. It is as wide as the bar's pill plus its margin, and adds the system
// inset on its own side (a notch) to that width, with its background running
// under it. What a tab does and how it animates is HomeNavItem's.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_nav_entry.dart';
import 'package:foxora/features/home/widgets/home_nav_item.dart';

class HomeNavRail extends StatelessWidget {
  const HomeNavRail({
    required this.selected,
    required this.onSelected,
    super.key,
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
                  horizontal: AppSpacing.s2,
                  vertical: AppSpacing.s3,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: AppSpacing.s3,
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
