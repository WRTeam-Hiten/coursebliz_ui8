// ────────────────────────────────────────────────────────────────
// AppTextTheme
// The type scale: Figma's "Type/*" styles in Google Sans Flex, all 15
// Material 3 roles, each with its line height. Sizes, weights, spacing and
// heights only; AppTheme applies the ColorScheme's onSurface over it.
//
// Line height: the font's own "Auto" height (ascent + descent / em), which
// gives Figma's 12 → 15, 16 → 20 and 24 → 30 boxes. `opsz` follows the font
// size, as Figma's "Auto" optical size does; without it small text renders
// about 5% narrower than the design.
//
// Urdu: Google Sans Flex has no Urdu letters, so every style falls back to
// Noto Naskh Arabic, bundled so Urdu looks the same on every platform.
//
// The platform scale ([platformTextTheme]) is the platform-font scale the
// sign-in and onboarding screens and the snackbar are drawn in (see
// AppPlatformTextTheme).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/localization/app_translations.dart';

abstract final class AppTextTheme {
  /// The bundled family every style is drawn in.
  static const String fontFamily = 'GoogleSansFlex';

  /// The bundled family Urdu letters fall back to.
  static const String fallbackFontFamily = 'NotoNaskhArabic';

  /// The fallback list every style carries.
  static const List<String> fontFamilyFallback = [fallbackFontFamily];

  static const double _lineHeight = 1.252;

  /// The full scale, without colors.
  static final TextTheme textTheme = TextTheme(
    // Material 3 display sizes; the Figma file has no display style.
    displayLarge: _style(size: 57, weight: FontWeight.w400, spacing: -0.25),
    displayMedium: _style(size: 45, weight: FontWeight.w400),
    displaySmall: _style(size: 36, weight: FontWeight.w400),
    // Material 3 size in the Figma headline weight; not in the Figma file.
    headlineLarge: _style(size: 32, weight: FontWeight.w700),
    // Figma: Type/headline/medium
    headlineMedium: _style(size: 28, weight: FontWeight.w700),
    // Figma: Type/headline/small
    headlineSmall: _style(size: 24, weight: FontWeight.w700),
    // Figma: Type/title/large
    titleLarge: _style(size: 22, weight: FontWeight.w700),
    // Figma: Type/title/medium
    titleMedium: _style(size: 16, weight: FontWeight.w700, spacing: 0.15),
    // Figma: Type/title/small
    titleSmall: _style(size: 14, weight: FontWeight.w600, spacing: 0.1),
    // Material 3 size and spacing; the Figma file has no body/large.
    bodyLarge: _style(size: 16, weight: FontWeight.w400, spacing: 0.5),
    // Figma: Type/body/medium
    bodyMedium: _style(size: 14, weight: FontWeight.w400, spacing: 0.25),
    // Figma: Type/body/small
    bodySmall: _style(size: 12, weight: FontWeight.w400),
    // Figma: Type/label/large
    labelLarge: _style(size: 14, weight: FontWeight.w500),
    // Figma: Type/label/medium
    labelMedium: _style(size: 12, weight: FontWeight.w500),
    // Figma: Type/label/small
    labelSmall: _style(size: 11, weight: FontWeight.w500),
  );

  /// [textTheme] in [onSurface], as ThemeData takes it.
  static TextTheme build(Color onSurface) =>
      textTheme.apply(bodyColor: onSurface, displayColor: onSurface);

  /// The platform-font scale: no family of its own, so it draws in the
  /// platform's font, with Material 3's line heights and spacing beneath it.
  /// Used by AppPlatformTextTheme and the snackbar.
  static const TextTheme platformTextTheme = TextTheme(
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

  /// The fallback of [platformTextTheme] for [locale]: only in Urdu, where
  /// Latin letters come from Google Sans Flex and Urdu ones from
  /// [fallbackFontFamily]. In English it is null: on the web the platform
  /// font is not registered, so a listed fallback would be drawn instead of
  /// it.
  static List<String>? platformFontFamilyFallback(Locale locale) {
    return locale.languageCode == AppTranslations.urLocale.languageCode
        ? const [fontFamily, fallbackFontFamily]
        : null;
  }

  /// The name main.dart reads; see [platformFontFamilyFallback].
  static List<String>? baseFontFamilyFallback(Locale locale) =>
      platformFontFamilyFallback(locale);

  // Letter spacing and height are explicit so the Material 3 defaults don't
  // leak in.
  static TextStyle _style({
    required double size,
    required FontWeight weight,
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      fontSize: size,
      fontWeight: weight,
      fontVariations: [
        FontVariation.weight(weight.value.toDouble()),
        FontVariation.opticalSize(size),
      ],
      letterSpacing: spacing,
      height: _lineHeight,
    );
  }
}
