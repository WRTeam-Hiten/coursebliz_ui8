// ────────────────────────────────────────────────────────────────
// AppFooterNote
// The panel's closing line ("Happy Learning" under My Progress, "Great Going
// Champ" under Course Info): centered muted body text on 16 of vertical padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A centered muted note at the foot of a list.
class AppFooterNote extends StatelessWidget {
  /// Shows [label].
  const AppFooterNote({required this.label, super.key});

  /// The note (already translated).
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: AppSpacing.s4,
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
