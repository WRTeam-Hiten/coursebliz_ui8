// ────────────────────────────────────────────────────────────────
// AppInputVisibilityIcon
// The show/hide icon of a password field: Figma's eye-slash while the
// password is hidden, Material's outlined eye once it is shown (Figma draws
// only the hidden state).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_input_field_icon.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The 24 password visibility icon, in [color].
class AppInputVisibilityIcon extends StatelessWidget {
  /// Draws the icon for the [obscured] state.
  const AppInputVisibilityIcon({
    required this.obscured,
    required this.color,
    super.key,
  });

  /// Whether the password is hidden (draws the eye-slash).
  final bool obscured;

  /// The icon's color.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return obscured
        ? AppInputFieldIcon.eyeSlash(color: color)
        : Icon(Icons.visibility_outlined, size: AppIconSize.s24, color: color);
  }
}
