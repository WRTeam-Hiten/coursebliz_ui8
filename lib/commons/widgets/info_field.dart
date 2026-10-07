// ────────────────────────────────────────────────────────────────
// InfoField
// Figma's "Info Container": a small grey key over its value, 6 apart (the
// Checkout billing card and the Billing Details sheet).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';

class InfoField extends StatelessWidget {
  const InfoField({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing6,
      children: [
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: textTheme.labelLarge?.copyWith(color: colorScheme.onSurface),
        ),
      ],
    );
  }
}
