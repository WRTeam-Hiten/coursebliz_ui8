// ────────────────────────────────────────────────────────────────
// MyCourseFooter
// The panel's closing line ("Happy Learning" under My Progress, "Great Going
// Champ" under Course Info): centered muted body text on 16 of vertical padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class MyCourseFooter extends StatelessWidget {
  const MyCourseFooter({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: ThemeConstants.spacing16,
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
