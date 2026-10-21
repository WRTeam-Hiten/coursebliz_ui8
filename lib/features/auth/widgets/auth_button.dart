// ────────────────────────────────────────────────────────────────
// AuthButton
// The pill buttons of the sign-in screens: AppButton with the platform
// font's title/small label in bold (the screens are drawn in the platform
// font, so the label style is read here, under AppPlatformTextTheme).
// Variants follow AppButton's: `.dark` (the main action, optionally with the
// forward arrow), `.tonal` (Skip For Now), `.outlined` (Create Now before the
// form is filled) and `.pill` (Clear).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

enum _AuthButtonVariant { dark, tonal, outlined, pill }

/// A sign-in screen's pill button with the platform-font bold label.
class AuthButton extends StatelessWidget {
  /// The inverse-surface main action; [hasArrow] adds the forward arrow.
  const AuthButton.dark({
    required this.label,
    required this.onPressed,
    super.key,
    this.hasArrow = false,
  }) : _variant = _AuthButtonVariant.dark;

  /// The brand-container pill (Skip For Now).
  const AuthButton.tonal({
    required this.label,
    required this.onPressed,
    super.key,
  }) : hasArrow = false,
       _variant = _AuthButtonVariant.tonal;

  /// The lowest-surface pill with a dim outline; [hasArrow] adds the arrow.
  const AuthButton.outlined({
    required this.label,
    required this.onPressed,
    super.key,
    this.hasArrow = false,
  }) : _variant = _AuthButtonVariant.outlined;

  /// The plain grey pill (Clear).
  const AuthButton.pill({
    required this.label,
    required this.onPressed,
    super.key,
  }) : hasArrow = false,
       _variant = _AuthButtonVariant.pill;

  /// The translated label.
  final String label;

  /// Called on tap; null disables the button.
  final VoidCallback? onPressed;

  /// Whether the forward arrow follows the label.
  final bool hasArrow;

  final _AuthButtonVariant _variant;

  // Figma's label tracking.
  static const double _letterSpacing = 0.15;

  @override
  Widget build(BuildContext context) {
    final style = context.text.titleSmall?.copyWith(
      fontWeight: FontWeight.bold,
      letterSpacing: _letterSpacing,
    );
    // The same arrow as Login's, mirrored right to left by AppIcon.
    final icon = hasArrow ? AppAssets.homeArrowRight : null;

    return switch (_variant) {
      _AuthButtonVariant.dark => AppButton.dark(
        label: label,
        onPressed: onPressed,
        icon: icon,
        labelStyle: style,
      ),
      _AuthButtonVariant.tonal => AppButton.tonal(
        label: label,
        onPressed: onPressed,
        labelStyle: style,
      ),
      _AuthButtonVariant.outlined => AppButton.outlined(
        label: label,
        onPressed: onPressed,
        icon: icon,
        labelStyle: style,
      ),
      _AuthButtonVariant.pill => AppButton.pill(
        label: label,
        onPressed: onPressed,
        labelStyle: style,
      ),
    };
  }
}
