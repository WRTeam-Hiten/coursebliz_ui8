// ────────────────────────────────────────────────────────────────
// ProfileTopSection
// Brand-colored header (status-bar space > app bar with the title and the
// edit button) running 73 below the app bar, behind the top of the profile
// card that sits on it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/profile_constants.dart';
import '../models/profile_user.dart';
import 'profile_edit_button.dart';
import 'profile_info_card.dart';

class ProfileTopSection extends StatelessWidget {
  const ProfileTopSection({super.key, required this.user});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      ProfileConstants.statusBarMinHeight,
    );

    return Stack(
      children: [
        // ── Brand background (runs 73 under the app bar) ──
        PositionedDirectional(
          top: 0,
          start: 0,
          end: 0,
          height:
              topPadding +
              ProfileConstants.appBarHeight +
              ProfileConstants.headerBandHeight,
          child: ColoredBox(color: Theme.of(context).colorScheme.primary),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: topPadding),
            HomeContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _AppBar(),
                  Padding(
                    padding: const EdgeInsetsDirectional.all(
                      ThemeConstants.spacing16,
                    ),
                    child: ProfileInfoCard(user: user),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: ProfileConstants.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
          vertical: ThemeConstants.spacing12,
        ),
        child: Row(
          spacing: ThemeConstants.spacing16,
          children: [
            Expanded(
              child: Text(
                LabelKeys.profileTitle.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
            const ProfileEditButton(),
          ],
        ),
      ),
    );
  }
}
