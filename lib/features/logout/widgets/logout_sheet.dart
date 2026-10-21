// ────────────────────────────────────────────────────────────────
// LogoutSheet
// Figma's "Logout" bottom sheet, opened by the Logout row on the Profile
// screen: the close button over the pencil illustration, a centered title and
// message, and the "Logout" and "Keep Logged" pills side by side on the bottom
// bar. The close button closes it and "Logout" signs the user out (back to
// Login); "Keep Logged" closes the sheet and stays signed in.
//
// Figma's heading carries no title here (its title and subtitle layers are
// hidden), so this does not use the shared AppSheetFrame; the sheet is as high as
// its content.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class LogoutSheet extends StatelessWidget {
  const LogoutSheet({super.key});

  /// Opens the sheet; completes when it is closed.
  static Future<void> show() => AppBottomSheet.show<void>(const LogoutSheet());

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppContentWidth(
      shrinkWrapHeight: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceBright,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xxl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Heading(),
            // Scrolls when a short screen leaves the body too little room.
            const Flexible(child: SingleChildScrollView(child: _Body())),
            AppSheetBottomAction.noTopLine(
              boxShadow: AppSheetBottomAction.softShadow(colorScheme),
              child: const _Actions(),
            ),
          ],
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the close button at the end.
class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [AppSheetCloseButton()],
      ),
    );
  }
}

// Figma's "Tab View": 16 padding, the illustration and the text 16 apart.
class _Body extends StatelessWidget {
  const _Body();

  // Figma's "Education Icons-38 1" frame.
  static const double _illustrationWidth = 290.429;
  static const double _illustrationHeight = 222.117;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          const Center(
            // The ink and the blue follow the theme (onSurface, primary), so
            // the pencil stays visible on the dark sheet; in light mode they
            // are the colors Figma drew.
            child: AppIcon(
              AppAssets.logoutIllustration,
              size: _illustrationWidth,
              height: _illustrationHeight,
            ),
          ),
          // Figma's "Container": title and message 6 apart, both centered.
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                AppStrings.logoutTitle.tr,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                AppStrings.logoutMessage.tr,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// The demo keeps no session (the Login button just opens Home), so logging
// out goes back to Login, dropping every screen behind it (this sheet and the
// tab it was opened from) so Back cannot return to them.
void _logout() => unawaited(Get.offAllNamed<void>(AppRoutes.login));

// Figma's two equal pills 12 apart: "Logout" on the grey surface under a thin
// line, "Keep Logged" on the inverse surface.
class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: AppPillButton(
            label: AppStrings.profileLogout.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: colorScheme.surfaceDim,
            onTap: _logout,
          ),
        ),
        Expanded(
          child: AppPillButton(
            label: AppStrings.logoutKeepLogged.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            onTap: Get.back<void>,
          ),
        ),
      ],
    );
  }
}
