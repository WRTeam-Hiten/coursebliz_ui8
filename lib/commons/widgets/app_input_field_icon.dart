// ────────────────────────────────────────────────────────────────
// AppInputFieldIcon
// The Iconsax-style 24 icons of Figma's "Input Field" component (user, lock,
// eye-slash), drawn in one color the field picks for its state.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A 24 input field icon in [color].
class AppInputFieldIcon extends StatelessWidget {
  /// The person icon (a name field).
  const AppInputFieldIcon.user({required this.color, super.key})
    : _asset = AppAssets.inputUser;

  /// The padlock icon (a password field).
  const AppInputFieldIcon.lock({required this.color, super.key})
    : _asset = AppAssets.inputLock;

  /// The crossed-out eye (a hidden password).
  const AppInputFieldIcon.eyeSlash({required this.color, super.key})
    : _asset = AppAssets.inputEyeSlash;

  /// The icon's color.
  final Color color;

  final String _asset;

  @override
  Widget build(BuildContext context) {
    return AppImage(
      _asset,
      width: AppIconSize.s24,
      height: AppIconSize.s24,
      color: color,
    );
  }
}
