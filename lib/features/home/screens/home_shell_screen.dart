// ────────────────────────────────────────────────────────────────
// HomeShellScreen
// The page behind the bottom bar: Home, Explore, My Learning and Profile are
// tabs of this one screen, switched by the bar (or its side rail on a short
// screen) without opening a new screen each time. Which tab it opens on comes
// with the route (a HomeNavTab as the argument); without one it is Home.
//
// Explore tells it when its search is open, and the navigation is hidden for
// as long as that lasts.
// Local state: the selected tab, whether Explore is searching, and each tab's
// scroll controller.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/features/explore/screens/explore_screen.dart';
import 'package:foxora/features/home/screens/home_screen.dart';
import 'package:foxora/features/home/widgets/home_tab_scaffold.dart';
import 'package:foxora/features/home/widgets/home_tab_stack.dart';
import 'package:foxora/features/my_learning/screens/my_learning_screen.dart';
import 'package:foxora/features/profile/screens/profile_screen.dart';

class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  // Each tab's primary scroll controller, kept for as long as the screen is, so
  // a tab's list keeps its place while another tab is showing.
  final Map<HomeNavTab, ScrollController> _scrollControllers = {
    for (final tab in HomeNavTab.values) tab: ScrollController(),
  };

  HomeNavTab _selected = HomeNavTab.home;
  bool _searching = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The tab the route opens on is read once, before the first build.
    if (_started) return;
    _started = true;
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    if (arguments is HomeNavTab) _selected = arguments;
  }

  @override
  void dispose() {
    for (final controller in _scrollControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _select(HomeNavTab tab) {
    if (tab != _selected) setState(() => _selected = tab);
  }

  void _onSearchChanged(bool searching) {
    if (searching != _searching) setState(() => _searching = searching);
  }

  @override
  Widget build(BuildContext context) {
    // The selected tab's controller is the page's too, which is what a tap on
    // the status bar (iOS) scrolls to the top.
    return PrimaryScrollController(
      controller: _scrollControllers[_selected]!,
      child: HomeTabScaffold(
        selected: _selected,
        onSelected: _select,
        showNavigation: !_searching,
        body: HomeTabStack(
          selected: _selected,
          scrollControllers: _scrollControllers,
          tabBuilder: (tab) => switch (tab) {
            HomeNavTab.home => const HomeScreen(),
            HomeNavTab.explore => ExploreScreen(
              onSearchChanged: _onSearchChanged,
            ),
            HomeNavTab.myLearning => const MyLearningScreen(),
            HomeNavTab.profile => const ProfileScreen(),
          },
        ),
      ),
    );
  }
}
