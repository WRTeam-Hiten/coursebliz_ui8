// ────────────────────────────────────────────────────────────────
// ResetLinkSentScreen
// Logo + brand name > white card (illustration, title, subtitle, the resend
// prompt) > Open Mail App button pinned at the foot (AuthScaffold.pinned),
// with a round back button over the top start corner so the screen is not a
// dead end. Send Again confirms the link was resent; Open Mail App shows the
// demo notice.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_icon_button.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/features/auth/widgets/auth_button.dart';
import 'package:foxora/features/auth/widgets/auth_card.dart';
import 'package:foxora/features/auth/widgets/auth_link_text.dart';
import 'package:foxora/features/auth/widgets/auth_scaffold.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class ResetLinkSentScreen extends StatelessWidget {
  const ResetLinkSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold.pinned(
      leading: AppIconButton(
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        onPressed: Get.back<void>,
        color: context.colors.surfaceContainerLowest,
        child: const AppBackArrow(),
      ),
      card: AuthCard.message(
        header: const _Illustration(),
        title: AppStrings.resetLinkSentTitle.tr,
        subtitle: AppStrings.resetLinkSentSubtitle.tr,
        children: [
          AuthLinkText(
            sentence: AppStrings.resetLinkSentDidNotGetEmailPrompt.tr,
            links: {
              'link': (
                label: AppStrings.resetLinkSentSendAgain.tr,
                onTap: () =>
                    AppSnackbar.show(AppStrings.resetLinkSentAgainMessage.tr),
              ),
            },
          ),
        ],
      ),
      footer: AuthButton.dark(
        label: AppStrings.resetLinkSentOpenMailApp.tr,
        onPressed: showDemoNotice,
        hasArrow: true,
      ),
    );
  }
}

// The envelope picture: Figma's square frame with the picture a little below
// its middle, or a fixed strip on a short screen, where a square would not fit.
class _Illustration extends StatelessWidget {
  const _Illustration();

  static const double _height = 222;
  static const double _shortHeight = 140;
  static const Alignment _alignment = Alignment(0, 0.17);

  @override
  Widget build(BuildContext context) {
    if (ScreenSize.isShort(context)) {
      return const SizedBox(
        height: _shortHeight,
        child: AppImage(AppAssets.resetLinkSent, fit: BoxFit.contain),
      );
    }
    return const AspectRatio(
      aspectRatio: 1,
      child: Align(
        alignment: _alignment,
        child: AppImage(
          AppAssets.resetLinkSent,
          height: _height,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
