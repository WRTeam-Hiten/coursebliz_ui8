// ────────────────────────────────────────────────────────────────
// HomeIconLabel
// A 16px icon + text pair (rating, duration, students, chapters, ...).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import 'home_svg_icon.dart';

class HomeIconLabel extends StatelessWidget {
  const HomeIconLabel({
    super.key,
    required this.icon,
    required this.label,
    this.style,
    this.spacing = ThemeConstants.spacing4,
  });

  final String icon;
  final String label;
  final TextStyle? style;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        HomeSvgIcon(icon, size: ThemeConstants.iconSize16),
        Text(label, style: style),
      ],
    );
  }
}
