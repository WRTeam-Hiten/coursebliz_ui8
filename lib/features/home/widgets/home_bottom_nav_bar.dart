// ────────────────────────────────────────────────────────────────
// HomeBottomNavBar
// Figma's bottom bar: Home / Explore / My Learning / Profile, Home selected
// (its icon in the brand color on a pill). Figma designs only that state, and
// the other tabs have no screens yet, so the tabs are display-only.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_content_width.dart';
import 'home_svg_icon.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  static const List<_NavTab> _tabs = [
    _NavTab(
      icon: AssetsConstants.homeNavHome,
      label: LabelKeys.homeNavHome,
      isSelected: true,
    ),
    _NavTab(
      icon: AssetsConstants.homeNavExplore,
      label: LabelKeys.homeNavExplore,
    ),
    _NavTab(
      icon: AssetsConstants.homeNavMyLearning,
      label: LabelKeys.homeNavMyLearning,
    ),
    _NavTab(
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
              for (final tab in _tabs) Expanded(child: _NavItem(tab: tab)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTab {
  const _NavTab({
    required this.icon,
    required this.label,
    this.isSelected = false,
  });

  final String icon;
  final String label;
  final bool isSelected;
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab});

  final _NavTab tab;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // min: the bar is offered the Scaffold's whole height, which a default
    // (max) Column would fill.
    return Column(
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
                color: tab.isSelected ? colorScheme.primaryContainer : null,
                borderRadius: BorderRadius.circular(
                  HomeConstants.navPillRadius,
                ),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: ThemeConstants.spacing16,
                  vertical: ThemeConstants.spacing8,
                ),
                child: Center(
                  child: HomeSvgIcon(tab.icon, size: ThemeConstants.iconSize24),
                ),
              ),
            ),
          ),
        ),
        // Figma keeps each label on one line; a larger text size shrinks it
        // to its tab instead of overflowing into the next.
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
    );
  }
}
