// ────────────────────────────────────────────────────────────────
// ProfileThemeSwitch
// Figma's "Toggle" at the end of the Dark Mode row: on (brand track, light
// thumb at the end) while the app is dark, off (grey track, hollow thumb at
// the start) while it is light. It shows the theme the app is using now, so it
// starts on when the phone itself is dark.
//
// Figma draws the two states as two separate exports, so a change cross-fades
// between them. The switch only displays the state; the Dark Mode row takes the
// tap (see `toggle`), which flips the whole app between the light and dark
// themes: Get.changeThemeMode swaps GetMaterialApp's ThemeMode, and every screen
// rebuilds with the other scheme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/profile_constants.dart';

class ProfileThemeSwitch extends StatelessWidget {
  const ProfileThemeSwitch({super.key});

  // Whether the app is drawing its dark theme (whatever chose it: the phone's
  // setting or this switch).
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  // Switches the whole app to the other theme.
  static void toggle(BuildContext context) =>
      Get.changeThemeMode(isDark(context) ? ThemeMode.light : ThemeMode.dark);

  @override
  Widget build(BuildContext context) {
    final dark = isDark(context);

    return AnimatedSwitcher(
      duration: ThemeConstants.selectionDuration,
      child: HomeSvgIcon(
        dark ? AssetsConstants.profileToggleOn : AssetsConstants.profileToggle,
        key: ValueKey(dark),
        size: ProfileConstants.toggleWidth,
        height: ProfileConstants.toggleHeight,
      ),
    );
  }
}
