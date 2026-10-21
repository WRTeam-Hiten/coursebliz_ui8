// ────────────────────────────────────────────────────────────────
// LoginRememberRow
// The row under Login's fields: the 24 Remember Me check box and its label
// 8 apart at the start, the underlined Forgot Password link at the end, at
// least 12 apart. On a narrow phone or at a large text size the labels wrap.
// Both controls answer taps across 44 × 44.
// Local state: none (the screen owns whether the box is checked).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// Login's Remember Me check box and Forgot Password link.
class LoginRememberRow extends StatelessWidget {
  /// Shows the box checked when [isChecked].
  const LoginRememberRow({
    required this.isChecked,
    required this.onToggle,
    required this.onForgotPassword,
    super.key,
  });

  /// Whether Remember Me is checked.
  final bool isChecked;

  /// Called when the box is tapped.
  final VoidCallback onToggle;

  /// Called when Forgot Password is tapped.
  final VoidCallback onForgotPassword;

  // Figma's check box: 24 square, 7 round, a 1.5 outline and a 16 tick.
  static const double _boxSize = 24;
  static const double _boxRadius = 7;
  static const double _boxStroke = 1.5;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labelStyle = context.text.labelLarge;
    final remember = AppStrings.loginRememberMe.tr;
    final forgot = AppStrings.loginForgetPassword.tr;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s2,
            children: [
              AppTapSurface.check(
                selected: isChecked,
                onTap: onToggle,
                borderRadius: BorderRadius.circular(_boxRadius),
                semanticsLabel: remember,
                child: Container(
                  width: _boxSize,
                  height: _boxSize,
                  decoration: BoxDecoration(
                    color: isChecked ? colors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(_boxRadius),
                    border: Border.all(
                      color: isChecked
                          ? colors.primary
                          : colors.onSurfaceVariant,
                      width: _boxStroke,
                    ),
                  ),
                  child: isChecked
                      ? Icon(
                          Icons.check_rounded,
                          size: AppIconSize.s16,
                          color: colors.onPrimary,
                        )
                      : null,
                ),
              ),
              Flexible(
                child: ExcludeSemantics(
                  child: Text(
                    remember,
                    style: labelStyle?.copyWith(color: colors.onSurface),
                  ),
                ),
              ),
            ],
          ),
        ),
        const AppGap.s3(),
        Flexible(
          child: Semantics(
            link: true,
            child: AppTapTarget(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onForgotPassword,
                child: Text(
                  forgot,
                  textAlign: TextAlign.end,
                  style: labelStyle?.copyWith(
                    color: colors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.primary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
