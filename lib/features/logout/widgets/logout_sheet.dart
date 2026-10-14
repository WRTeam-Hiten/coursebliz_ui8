// ────────────────────────────────────────────────────────────────
// LogoutSheet
// Figma's "Logout" bottom sheet, opened by the Logout row on the Profile
// screen: the close button over the pencil illustration, a centered title and
// message, and the "Logout" and "Keep Logged" pills side by side on the bottom
// bar. The close button closes it and "Logout" signs the user out (back to
// Login); "Keep Logged" closes the sheet and stays signed in.
//
// Figma's heading carries no title here (its title and subtitle layers are
// hidden), so this does not use the shared SheetFrame; the sheet is as high as
// its content.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/logout_constants.dart';

class LogoutSheet extends StatelessWidget {
  const LogoutSheet({super.key});

  static void show() {
    SpringBottomSheet.show(const LogoutSheet());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceBright,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(ThemeConstants.radius24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Heading(),
              // Scrolls when a short screen leaves the body too little room.
              const Flexible(child: SingleChildScrollView(child: _Body())),
              SheetBottomAction(
                hasTopLine: false,
                boxShadow: SheetBottomAction.softShadow(colorScheme),
                child: const _Actions(),
              ),
            ],
          ),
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
      padding: EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [SheetCloseButton()],
      ),
    );
  }
}

// Figma's "Tab View": 16 padding, the illustration and the text 16 apart.
class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          Center(
            // The ink and the blue follow the theme (onSurface, primary), so
            // the pencil stays visible on the dark sheet; in light mode they
            // are the colors Figma drew.
            child: HomeSvgIcon(
              AssetsConstants.logoutIllustration,
              size: LogoutConstants.illustrationWidth,
              height: LogoutConstants.illustrationHeight,
            ),
          ),
          // Figma's "Container": title and message 6 apart, both centered.
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                LabelKeys.logoutTitle.tr,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                LabelKeys.logoutMessage.tr,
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

// There is no session to end yet (the Login button just opens Home), so logging
// out is the mirror of that: back to Login, dropping every screen behind it
// (this sheet and the tab it was opened from) so Back cannot return to them.
void _logout() => Get.offAllNamed(AppRoutes.login);

// Figma's two equal pills 12 apart: "Logout" on the grey surface under a thin
// line, "Keep Logged" on the inverse surface.
class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.profileLogout.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: colorScheme.surfaceDim,
            onTap: _logout,
          ),
        ),
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.logoutKeepLogged.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            onTap: Get.back,
          ),
        ),
      ],
    );
  }
}
