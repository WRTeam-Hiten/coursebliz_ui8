// ────────────────────────────────────────────────────────────────
// HomeBottomNavBar
// Figma's bottom bar: Home / Explore / My Learning / Profile, the `selected`
// tab's icon in the brand color on a pill. A tap asks for that tab through
// `onSelected`; the bar itself stays put as the tabs change.
// What each tab does and how it animates is HomeNavItem's. On a short screen
// (see ScreenSize) HomeNavRail stands in for this bar.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_content_width.dart';
import 'home_nav_item.dart';

export 'home_nav_item.dart' show HomeNavTab;

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final HomeNavTab selected;
  final ValueChanged<HomeNavTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: HomeConstants.navShadowAlpha,
            ),
            offset: const Offset(0, HomeConstants.navShadowOffsetY),
            blurRadius: HomeConstants.navShadowBlur,
          ),
        ],
      ),
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing12,
            ThemeConstants.spacing16,
            HomeConstants.navBottomPadding +
                MediaQuery.paddingOf(context).bottom,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing16,
            children: [
              for (final tab in HomeNavEntry.all)
                Expanded(
                  child: HomeNavItem(
                    tab: tab,
                    isSelected: tab.tab == selected,
                    onTap: () => onSelected(tab.tab),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
