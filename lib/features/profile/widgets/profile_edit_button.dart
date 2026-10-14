// ────────────────────────────────────────────────────────────────
// ProfileEditButton
// The app bar's round pencil button: a lighter brand circle with Figma's
// "Shadow - L" under it. There is no edit screen yet, so a tap only answers
// with the press squeeze.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/round_button.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/profile_constants.dart';

// Figma fills the circle with a literal #99AEFC (the Boby brand's Primary 60),
// not a token; the header it sits on is `primary` in light and dark alike, so
// this is theme-invariant too.
const Color _fill = AppColorsBoby.primary60;

class ProfileEditButton extends StatelessWidget {
  const ProfileEditButton({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundButton(
      color: _fill,
      padding: ThemeConstants.spacing8,
      onTap: pressOnly,
      boxShadow: [
        BoxShadow(
          color: Theme.of(
            context,
          ).colorScheme.shadow.withValues(alpha: ProfileConstants.shadowAlpha),
          offset: const Offset(0, ProfileConstants.shadowOffsetY),
          blurRadius: ProfileConstants.shadowBlur,
        ),
      ],
      child: const HomeSvgIcon(
        AssetsConstants.profileEdit,
        size: ThemeConstants.iconSize24,
      ),
    );
  }
}
