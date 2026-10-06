// ────────────────────────────────────────────────────────────────
// ProfileScreen
// The Profile tab: a ListView of the brand header with the profile card, the
// streak / rewards cards and the menu cards, above the bottom navigation bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../home/widgets/home_bottom_nav_bar.dart';
import '../../home/widgets/home_content_width.dart';
import '../repositories/data_repository.dart';
import '../widgets/profile_menu_list.dart';
import '../widgets/profile_quick_actions.dart';
import '../widgets/profile_top_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const ProfileRepository _repository = ProfileRepository();

  @override
  Widget build(BuildContext context) {
    final user = _repository.getUser();

    // White status bar icons over the brand header.
    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
        ),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: Theme.of(context).colorScheme.primaryFixed,
          bottomNavigationBar: const HomeBottomNavBar(
            selected: HomeNavTab.profile,
          ),
          body: ListView(
            // The header draws its brand background behind the status bar and
            // adds that inset itself; ListView's default top padding would
            // double it. The bottom bar takes the navigation inset.
            padding: EdgeInsets.zero,
            children: [
              ProfileTopSection(user: user),
              FadeSlideIn(
                child: HomeContentWidth(child: ProfileQuickActions(user: user)),
              ),
              FadeSlideIn(
                child: HomeContentWidth(
                  child: ProfileMenuList(
                    sections: _repository.getMenuSections(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
