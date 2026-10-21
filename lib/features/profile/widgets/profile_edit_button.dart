// ────────────────────────────────────────────────────────────────
// ProfileEditButton
// The app bar's round pencil button: a lighter brand circle with Figma's
// "Shadow - L" under it. Editing the profile is a demo action: a tap shows
// the demo notice. Figma fills the circle with the brand's Primary 60, a
// fixed color (the header under it is the brand color in both themes).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_round_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class ProfileEditButton extends StatelessWidget {
  const ProfileEditButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppRoundButton(
      color: context.appColors.brandFixed60,
      padding: AppSpacing.s2,
      onTap: showDemoNotice,
      semanticLabel: AppStrings.commonEditProfile.tr,
      boxShadow: AppShadows.soft(Theme.of(context).colorScheme),
      child: const AppIcon(
        AppAssets.profileEdit,
        size: AppIconSize.s24,
      ),
    );
  }
}
