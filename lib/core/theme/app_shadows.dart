// ────────────────────────────────────────────────────────────────
// Shadow recipes
// Figma's effect styles as BoxShadow lists. The color comes from the
// ColorScheme's shadow role, so the recipe follows the theme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

abstract final class AppShadows {
  // Figma's "Shadow - L" (blur 42 is already Flutter's blurRadius).
  static const double _softAlpha = 0.04;
  static const double _softOffsetY = 8;
  static const double _softBlur = 42;

  /// Figma's "Shadow - L": the soft drop shadow under a raised card or
  /// button.
  static List<BoxShadow> soft(ColorScheme colorScheme) => [
    BoxShadow(
      color: colorScheme.shadow.withValues(alpha: _softAlpha),
      offset: const Offset(0, _softOffsetY),
      blurRadius: _softBlur,
    ),
  ];

  /// Figma's "Shadow - L" mirrored upward: the soft shadow a bottom bar casts
  /// over the content above it.
  static List<BoxShadow> softUp(ColorScheme colorScheme) => [
    BoxShadow(
      color: colorScheme.shadow.withValues(alpha: _softAlpha),
      offset: const Offset(0, -_softOffsetY),
      blurRadius: _softBlur,
    ),
  ];
}
