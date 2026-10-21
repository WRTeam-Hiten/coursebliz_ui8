// ────────────────────────────────────────────────────────────────
// AppIconLabel
// A 16px icon + text pair (rating, duration, students, chapters, ...).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A 16 icon followed by a short label.
class AppIconLabel extends StatelessWidget {
  /// Shows [icon] then [label].
  const AppIconLabel({
    required this.icon,
    required this.label,
    super.key,
    this.style,
    this.spacing = AppSpacing.s1,
  });

  /// The SVG asset path.
  final String icon;

  /// The text (already translated).
  final String label;

  /// The label's style.
  final TextStyle? style;

  /// The gap between icon and label.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        AppIcon(icon, size: AppIconSize.s16),
        Text(label, style: style),
      ],
    );
  }
}
