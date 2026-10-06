// ────────────────────────────────────────────────────────────────
// HomeBottomNavBar
// Figma's bottom bar: Home / Explore / My Learning / Profile, the `selected`
// tab's icon in the brand color on a pill. Home, Explore and My Learning open
// their screens (replacing the current tab, so the stack stays flat); Profile
// has no screen yet, so that tab is display-only.
//
// Each tab has one stroke-only icon that the bar tints (brand when selected,
// on-surface otherwise), so a tab needs no second asset for its other state.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../constants/home_constants.dart';
import 'home_content_width.dart';
import 'home_svg_icon.dart';

enum HomeNavTab { home, explore, myLearning, profile }

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key, this.selected = HomeNavTab.home});

  final HomeNavTab selected;

  static const List<_NavTab> _tabs = [
    _NavTab(
      tab: HomeNavTab.home,
      icon: AssetsConstants.homeNavHome,
      label: LabelKeys.homeNavHome,
      route: AppRoutes.home,
    ),
    _NavTab(
      tab: HomeNavTab.explore,
      icon: AssetsConstants.homeNavExplore,
      label: LabelKeys.homeNavExplore,
      route: AppRoutes.explore,
    ),
    _NavTab(
      tab: HomeNavTab.myLearning,
      icon: AssetsConstants.homeNavMyLearning,
      label: LabelKeys.homeNavMyLearning,
      route: AppRoutes.myLearning,
    ),
    _NavTab(
      tab: HomeNavTab.profile,
      icon: AssetsConstants.homeNavProfile,
      label: LabelKeys.homeNavProfile,
    ),
  ];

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
              for (final tab in _tabs)
                Expanded(
                  child: _NavItem(tab: tab, isSelected: tab.tab == selected),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTab {
  const _NavTab({
    required this.tab,
    required this.icon,
    required this.label,
    this.route,
  });

  final HomeNavTab tab;
  final String icon;
  final String label;

  // null for a tab whose screen does not exist yet.
  final String? route;
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab, required this.isSelected});

  final _NavTab tab;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final route = tab.route;
    // Tapping the tab you are on, or one with no screen yet, does nothing.
    final VoidCallback? onTap = route == null || isSelected
        ? null
        : () => Get.offNamed(route);

    // The whole item (label included) takes the tap; the ripple is the pill's.
    // min: the bar is offered the Scaffold's whole height, which a default
    // (max) Column would fill.
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: ThemeConstants.spacing4,
          children: [
            // The pill fills its share of the row up to Figma's 77.5.
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: HomeConstants.navPillWidth,
              ),
              child: SizedBox(
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: isSelected ? colorScheme.primaryContainer : null,
                    borderRadius: BorderRadius.circular(
                      HomeConstants.navPillRadius,
                    ),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    borderRadius: BorderRadius.circular(
                      HomeConstants.navPillRadius,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: onTap,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: ThemeConstants.spacing16,
                          vertical: ThemeConstants.spacing8,
                        ),
                        child: Center(
                          child: HomeSvgIcon(
                            tab.icon,
                            size: ThemeConstants.iconSize24,
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Figma keeps each label on one line; a larger text size shrinks
            // it to its tab instead of overflowing into the next.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                tab.label.tr,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
