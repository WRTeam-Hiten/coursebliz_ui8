import 'package:flutter/material.dart';

import 'app_brand.dart';
import 'app_color_extension.dart';
import 'app_text_theme.dart';
import 'color_tokens.dart';

/// Builds the app's [ThemeData] from Layer 1 ([ColorTokens]) and Layer 2
/// ([AppColorExtension]). This is the only file that should construct a
/// [ThemeData] — widgets and other theme files must not build their own.
///
/// [brand] selects which Figma mode's Primary/Secondary to use (see
/// [AppBrand]); pass it through from wherever the app tracks the user's
/// selected brand, e.g. `AppTheme.light(AppBrand.boby)`. [fontFamilyFallback]
/// is the fallback of the app-wide text styles (see
/// [AppTextTheme.baseFontFamilyFallback]); null leaves them as they are.
class AppTheme {
  AppTheme._();

  static ThemeData light([
    AppBrand brand = AppBrand.defaultBrand,
    List<String>? fontFamilyFallback,
  ]) {
    final colorScheme = ColorTokens.lightScheme(brand);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      extensions: [AppColorExtension.light()],
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: AppTextTheme.textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
        fontFamilyFallback: fontFamilyFallback,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        titleTextStyle: AppTextTheme.textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
    );
  }

  static ThemeData dark([
    AppBrand brand = AppBrand.defaultBrand,
    List<String>? fontFamilyFallback,
  ]) {
    final colorScheme = ColorTokens.darkScheme(brand);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      extensions: [AppColorExtension.dark()],
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: AppTextTheme.textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
        fontFamilyFallback: fontFamilyFallback,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        titleTextStyle: AppTextTheme.textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
    );
  }
}
