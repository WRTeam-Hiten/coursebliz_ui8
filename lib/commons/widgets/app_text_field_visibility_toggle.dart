import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_input_visibility_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

/// A password field's show/hide eye: answers taps across 44 × 44 without
/// growing the box, and names what it does for a long press and a screen
/// reader. Internal to AppTextField.
class AppTextFieldVisibilityToggle extends StatelessWidget {
  /// The eye for a field whose text is [obscured], drawn in [color].
  const AppTextFieldVisibilityToggle({
    required this.obscured,
    required this.color,
    required this.onTap,
    super.key,
  });

  /// Whether the text is hidden.
  final bool obscured;

  /// The icon's color.
  final Color color;

  /// Flips the visibility.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppTapTarget(
      child: Tooltip(
        message:
            (obscured
                    ? AppStrings.commonShowPassword
                    : AppStrings.commonHidePassword)
                .tr,
        child: Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: AppInputVisibilityIcon(obscured: obscured, color: color),
          ),
        ),
      ),
    );
  }
}
