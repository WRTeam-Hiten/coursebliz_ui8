// ────────────────────────────────────────────────────────────────
// AppInfoField
// Figma's "Info Container": a small grey key over its value, 6 apart (the
// Checkout billing card and the Billing Details sheet).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A muted label over its value.
class AppInfoField extends StatelessWidget {
  /// Shows [label] over [value].
  const AppInfoField({required this.label, required this.value, super.key});

  /// The field name (already translated).
  final String label;

  /// The field value.
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s1Half,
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
