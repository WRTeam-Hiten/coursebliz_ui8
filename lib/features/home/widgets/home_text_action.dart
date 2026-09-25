// ────────────────────────────────────────────────────────────────
// HomeTextAction
// Centered "label + arrow" call to action ("Enroll Now →",
// "Start Learning ▷") that closes a card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import 'home_svg_icon.dart';

class HomeTextAction extends StatelessWidget {
  const HomeTextAction({super.key, required this.label, required this.icon});

  final String label;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: ThemeConstants.spacing10,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        HomeSvgIcon(icon, size: ThemeConstants.iconSize18),
      ],
    );
  }
}
