import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// An AppTextField's 12-radius box: at least 48 high, 14 / 12 padding, in
/// [fill] with a [borderColor] outline. Internal to AppTextField.
class AppTextFieldBox extends StatelessWidget {
  /// The box around [child].
  const AppTextFieldBox({
    required this.fill,
    required this.borderColor,
    required this.child,
    super.key,
  });

  static const double _minHeight = 48;

  /// The box's fill.
  final Color fill;

  /// The outline color (error, focused or idle).
  final Color borderColor;

  /// The row of icons and text inside the box.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: _minHeight),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s3Half,
        vertical: AppSpacing.s3,
      ),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }
}
