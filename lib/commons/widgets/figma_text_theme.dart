// ────────────────────────────────────────────────────────────────
// FigmaTextTheme
// Layers Figma's "Type/*" roles (AppTextTheme.figmaTextTheme) over the
// ambient text theme for one screen, so its widgets read
// Theme.of(context).textTheme.<role> with no per-widget overrides.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/theme/app_text_theme.dart';

class FigmaTextTheme extends StatelessWidget {
  const FigmaTextTheme({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.merge(AppTextTheme.figmaTextTheme),
      ),
      child: child,
    );
  }
}
