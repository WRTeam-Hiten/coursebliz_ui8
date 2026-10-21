// ────────────────────────────────────────────────────────────────
// ProfileTopSection
// Brand-colored header (status-bar space > app bar with the title and the
// edit button) running 73 below the app bar, behind the top of the profile
// card that sits on it.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/profile/constants/profile_constants.dart';
import 'package:foxora/features/profile/models/profile_user.dart';
import 'package:foxora/features/profile/widgets/profile_edit_button.dart';
import 'package:foxora/features/profile/widgets/profile_info_card.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:get/get.dart';

class ProfileTopSection extends StatelessWidget {
  const ProfileTopSection({required this.user, super.key});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      AppLayout.statusBarMinHeight,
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
              AppLayout.appBarHeight +
              ProfileConstants.headerBandHeight,
          child: ColoredBox(color: Theme.of(context).colorScheme.primary),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: topPadding),
            AppContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _AppBar(),
                  Padding(
                    padding: const EdgeInsetsDirectional.all(
                      AppSpacing.s4,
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
      height: AppLayout.appBarHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Row(
          spacing: AppSpacing.s4,
          children: [
            Expanded(
              child: Text(
                AppStrings.profileTitle.tr,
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
