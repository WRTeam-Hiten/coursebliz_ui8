// ────────────────────────────────────────────────────────────────
// AppButtonContent
// Internal to AppButton (not exported from the widgets barrel): the label with
// its optional leading widget and trailing icon, 12 apart, centered.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// An AppButton's label row: [leading], the label and the [icon].
class AppButtonContent extends StatelessWidget {
  /// The [label] in [style], after [leading] and before [icon] (drawn
  /// [iconSize] in the label's color); [expand] fills the width.
  const AppButtonContent({
    required this.label,
    required this.style,
    required this.icon,
    required this.iconSize,
    required this.leading,
    required this.expand,
    super.key,
  });

  /// The translated label.
  final String label;

  /// The label's style; its color also tints [icon].
  final TextStyle style;

  /// An icon asset drawn after the label.
  final String? icon;

  /// The size of [icon].
  final double iconSize;

  /// A widget drawn before the label as given.
  final Widget? leading;

  /// Whether the row fills its width or hugs its children.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final leading = this.leading;
    final icon = this.icon;

    return Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.s3,
      children: [
        ?leading,
        Flexible(
          child: Text(label, textAlign: TextAlign.center, style: style),
        ),
        if (icon != null)
          // Forward arrows are mirrored right to left by AppIcon.
          AppIcon(icon, size: iconSize, color: style.color),
      ],
    );
  }
}
