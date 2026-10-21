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
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_nav_entry.dart';
import 'package:foxora/features/home/widgets/home_nav_item.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    required this.selected,
    required this.onSelected,
    super.key,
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
      child: AppContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppSpacing.s4,
            AppSpacing.s3,
            AppSpacing.s4,
            AppSpacing.s3Half + MediaQuery.paddingOf(context).bottom,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s4,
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
