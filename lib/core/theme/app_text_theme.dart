import 'package:flutter/material.dart';

/// Font sizes/weights only — no colors. `app_theme.dart` (which builds the
/// final [ThemeData]) applies [colorScheme.onSurface] on top of this via
/// `TextTheme.apply()`, so text always follows the active brand/brightness.
class AppTextTheme {
  AppTextTheme._();

  static const TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
    titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
  );

  static const String figmaFontFamily = 'GoogleSansFlex';

  // The font's own "Auto" line height (ascent + descent / em) — gives
  // Figma's 12 -> 15, 16 -> 20, 24 -> 30 boxes.
  static const double _figmaLineHeight = 1.252;

  /// Figma's "Type/*" roles, in Google Sans Flex. Their sizes/weights differ
  /// from [textTheme] (e.g. titleSmall is 14/600 here, 16/500 there), so
  /// they're kept apart and layered on with `FigmaTextTheme` for screens
  /// built from the Figma type scale instead of replacing the app-wide one.
  static final TextTheme figmaTextTheme = TextTheme(
    headlineMedium: _figmaStyle(size: 28, weight: FontWeight.w700),
    headlineSmall: _figmaStyle(size: 24, weight: FontWeight.w700),
    titleLarge: _figmaStyle(size: 22, weight: FontWeight.w700),
    titleMedium: _figmaStyle(
      size: 16,
      weight: FontWeight.w700,
      letterSpacing: 0.15,
    ),
    titleSmall: _figmaStyle(
      size: 14,
      weight: FontWeight.w600,
      letterSpacing: 0.1,
    ),
    bodyMedium: _figmaStyle(
      size: 14,
      weight: FontWeight.w400,
      letterSpacing: 0.25,
    ),
    bodySmall: _figmaStyle(size: 12, weight: FontWeight.w400),
    labelLarge: _figmaStyle(size: 14, weight: FontWeight.w500),
    labelMedium: _figmaStyle(size: 12, weight: FontWeight.w500),
    labelSmall: _figmaStyle(size: 11, weight: FontWeight.w500),
  );

  // `opsz` follows the font size, as Figma's "Auto" optical size does —
  // without it small text renders ~5% narrower than the design. Letter
  // spacing and height are explicit so the Material 3 defaults don't leak in.
  static TextStyle _figmaStyle({
    required double size,
    required FontWeight weight,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: figmaFontFamily,
      fontSize: size,
      fontWeight: weight,
      fontVariations: [
        FontVariation.weight(weight.value.toDouble()),
        FontVariation.opticalSize(size),
      ],
      letterSpacing: letterSpacing,
      height: _figmaLineHeight,
    );
  }
}
