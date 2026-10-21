// ────────────────────────────────────────────────────────────────
// HomeTabScaffold
// The page the bottom-bar tabs (Home, Explore, My Learning, Profile) share: the
// Primary/Fixed page background with the tabs' body and the navigation. On a
// tall screen the navigation is the bar under the body; on a short one (a
// phone on its side) it is a rail beside it, which keeps the whole height for
// the body. Without the navigation (Explore hides it while searching) the body
// has the page to itself.
//
// The tabs are switched inside this one page, so the system back gesture on
// Explore, My Learning or Profile would leave the app; it goes to Home instead,
// and leaves the app from Home. While the navigation is hidden the body
// handles back itself (Explore leaves its search).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/features/home/widgets/home_bottom_nav_bar.dart';
import 'package:foxora/features/home/widgets/home_nav_rail.dart';
import 'package:foxora/utils/screen_size.dart';

class HomeTabScaffold extends StatelessWidget {
  const HomeTabScaffold({
    required this.selected,
    required this.onSelected,
    required this.body,
    super.key,
    this.showNavigation = true,
  });

  final HomeNavTab selected;

  // A tab was picked on the navigation, or back asked for Home.
  final ValueChanged<HomeNavTab> onSelected;
  final Widget body;
  final bool showNavigation;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: selected == HomeNavTab.home || !showNavigation,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && showNavigation) onSelected(HomeNavTab.home);
      },
      child: _TabLayout(
        selected: selected,
        onSelected: onSelected,
        body: body,
        showNavigation: showNavigation,
      ),
    );
  }
}

// The scaffold itself: the bar under the body, or the rail beside it.
class _TabLayout extends StatelessWidget {
  const _TabLayout({
    required this.selected,
    required this.onSelected,
    required this.body,
    required this.showNavigation,
  });

  final HomeNavTab selected;
  final ValueChanged<HomeNavTab> onSelected;
  final Widget body;
  final bool showNavigation;

  @override
  Widget build(BuildContext context) {
    // Sits on Primary/Fixed, not the theme's plain surface.
    final backgroundColor = Theme.of(context).colorScheme.primaryFixed;

    if (!ScreenSize.isShort(context)) {
      return Scaffold(
        backgroundColor: backgroundColor,
        bottomNavigationBar: showNavigation
            ? HomeBottomNavBar(selected: selected, onSelected: onSelected)
            : null,
        body: body,
      );
    }

    // The rail takes the inset on its own side and the body is kept clear of
    // the one at the foot (the gesture bar), so neither is padded twice.
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Row(
        children: [
          if (showNavigation)
            HomeNavRail(selected: selected, onSelected: onSelected),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: bottomInset),
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: true,
                removeLeft: showNavigation && !isRtl,
                removeRight: showNavigation && isRtl,
                child: body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
