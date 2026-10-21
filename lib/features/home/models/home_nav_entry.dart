import 'package:flutter/foundation.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';

/// One tab of the bottom navigation: which tab it picks, its stroke icon and
/// its label's translation key.
@immutable
class HomeNavEntry {
  const HomeNavEntry({
    required this.tab,
    required this.icon,
    required this.label,
  });

  final HomeNavTab tab;
  final String icon;

  /// An AppStrings key, translated where the tab is drawn.
  final String label;

  /// The four tabs, in the order the bar shows them.
  static const List<HomeNavEntry> all = [
    HomeNavEntry(
      tab: HomeNavTab.home,
      icon: AppAssets.homeNavHome,
      label: AppStrings.homeNavHome,
    ),
    HomeNavEntry(
      tab: HomeNavTab.explore,
      icon: AppAssets.homeNavExplore,
      label: AppStrings.homeNavExplore,
    ),
    HomeNavEntry(
      tab: HomeNavTab.myLearning,
      icon: AppAssets.homeNavMyLearning,
      label: AppStrings.homeNavMyLearning,
    ),
    HomeNavEntry(
      tab: HomeNavTab.profile,
      icon: AppAssets.homeNavProfile,
      label: AppStrings.homeNavProfile,
    ),
  ];

  HomeNavEntry copyWith({HomeNavTab? tab, String? icon, String? label}) =>
      HomeNavEntry(
        tab: tab ?? this.tab,
        icon: icon ?? this.icon,
        label: label ?? this.label,
      );

  @override
  bool operator ==(Object other) =>
      other is HomeNavEntry &&
      other.tab == tab &&
      other.icon == icon &&
      other.label == label;

  @override
  int get hashCode => Object.hash(tab, icon, label);
}
