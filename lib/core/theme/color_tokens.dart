import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'app_brand.dart';

/// LAYER 1 — Semantic Material 3 [ColorScheme].
///
/// Turns the raw tones from Layer 0 (`app_colors.dart`) into the roles
/// Flutter's Material widgets actually read (`colorScheme.primary`,
/// `colorScheme.surfaceContainerHigh`, ...). No hex values live here —
/// every field below is a reference to an `AppColors`/`AppColors<Brand>`
/// constant.
///
/// [lightScheme] and [darkScheme] both take the active [AppBrand] because
/// Primary/Secondary are the only tones that differ between brands; every
/// other role (surface, outline, error, ...) comes from the shared families
/// in [AppColors] and doesn't need a brand.
class ColorTokens {
  ColorTokens._();

  static ColorScheme lightScheme([AppBrand brand = AppBrand.defaultBrand]) {
    final p = _paletteFor(brand);
    return ColorScheme(
      brightness: Brightness.light,

      // Primary
      primary: p.primary50,
      onPrimary: p.primary90,
      primaryContainer: p.primary90,
      onPrimaryContainer: p.primary20,
      primaryFixed: p.primary90,
      primaryFixedDim: p.primary80,
      onPrimaryFixed: p.primary10,
      onPrimaryFixedVariant: p.primary20,

      // Secondary
      secondary: p.secondary50,
      onSecondary: p.secondary90,
      secondaryContainer: p.secondary90,
      onSecondaryContainer: p.secondary20,
      secondaryFixed: p.secondary90,
      secondaryFixedDim: p.secondary80,
      onSecondaryFixed: p.secondary10,
      onSecondaryFixedVariant: p.secondary20,

      // Error
      error: AppColors.error50,
      onError: AppColors.error90,
      errorContainer: AppColors.error90,
      onErrorContainer: AppColors.error20,

      // Surface
      surface: AppColors.neutral90,
      onSurface: AppColors.neutral10,
      surfaceBright: AppColors.neutral100,
      surfaceDim: AppColors.neutral80,

      // Surface containers
      surfaceContainerLowest: AppColors.neutral100,
      surfaceContainerLow: AppColors.neutral90,
      surfaceContainer: AppColors.neutral80,
      surfaceContainerHigh: AppColors.neutral70,
      surfaceContainerHighest: AppColors.neutral60,

      // Utility
      onSurfaceVariant: AppColors.neutral60,
      outline: AppColors.neutral70,
      outlineVariant: AppColors.neutral80,
      shadow: AppColors.neutral0,
      scrim: AppColors.neutral0,

      // Inverse
      inverseSurface: AppColors.neutral10,
      onInverseSurface: AppColors.neutral90,
      inversePrimary: p.primary80,

      // Surface tint
      surfaceTint: p.primary50,
    );
  }

  static ColorScheme darkScheme([AppBrand brand = AppBrand.defaultBrand]) {
    final p = _paletteFor(brand);
    return ColorScheme(
      brightness: Brightness.dark,

      // Primary
      primary: p.primary50,
      onPrimary: p.primary90,
      primaryContainer: p.primary10,
      onPrimaryContainer: p.primary90,
      // The pages (and their full-width panels) sit on Primary/Fixed. Figma's
      // tokens keep that role the light tint, which in a dark app left a pale
      // page behind dark cards, so here it is the page black, under the
      // lighter near-black cards.
      primaryFixed: AppColors.neutral0,
      primaryFixedDim: p.primary20,
      onPrimaryFixed: p.primary90,
      onPrimaryFixedVariant: p.primary80,

      // Secondary
      secondary: p.secondary50,
      onSecondary: p.secondary90,
      secondaryContainer: p.secondary10,
      onSecondaryContainer: p.secondary90,
      secondaryFixed: p.secondary90,
      secondaryFixedDim: p.secondary20,
      onSecondaryFixed: p.secondary90,
      onSecondaryFixedVariant: p.secondary80,

      // Error
      error: AppColors.error50,
      onError: AppColors.error90,
      errorContainer: AppColors.error10,
      onErrorContainer: AppColors.error90,

      // Surface
      surface: AppColors.neutral0,
      onSurface: AppColors.neutral100,
      surfaceBright: AppColors.neutral0,
      surfaceDim: AppColors.neutral10,

      // Surface containers
      surfaceContainerLowest: AppColors.neutral10,
      surfaceContainerLow: AppColors.neutral20,
      surfaceContainer: AppColors.neutral30,
      surfaceContainerHigh: AppColors.neutral30,
      surfaceContainerHighest: AppColors.neutral40,

      // Utility
      onSurfaceVariant: AppColors.neutral60,
      outline: AppColors.neutral30,
      outlineVariant: AppColors.neutral20,
      shadow: AppColors.neutral0,
      scrim: AppColors.neutral0,

      // Inverse
      inverseSurface: AppColors.neutral90,
      onInverseSurface: AppColors.neutral20,
      inversePrimary: p.primary20,

      // Surface tint
      surfaceTint: p.primary50,
    );
  }

  static _BrandPalette _paletteFor(AppBrand brand) {
    switch (brand) {
      case AppBrand.defaultBrand:
        return const _BrandPalette(
          primary10: AppColorsDefault.primary10,
          primary20: AppColorsDefault.primary20,
          primary50: AppColorsDefault.primary50,
          primary80: AppColorsDefault.primary80,
          primary90: AppColorsDefault.primary90,
          secondary10: AppColorsDefault.secondary10,
          secondary20: AppColorsDefault.secondary20,
          secondary50: AppColorsDefault.secondary50,
          secondary80: AppColorsDefault.secondary80,
          secondary90: AppColorsDefault.secondary90,
        );
      case AppBrand.boby:
        return const _BrandPalette(
          primary10: AppColorsBoby.primary10,
          primary20: AppColorsBoby.primary20,
          primary50: AppColorsBoby.primary50,
          primary80: AppColorsBoby.primary80,
          primary90: AppColorsBoby.primary90,
          secondary10: AppColorsBoby.secondary10,
          secondary20: AppColorsBoby.secondary20,
          secondary50: AppColorsBoby.secondary50,
          secondary80: AppColorsBoby.secondary80,
          secondary90: AppColorsBoby.secondary90,
        );
      case AppBrand.muny:
        return const _BrandPalette(
          primary10: AppColorsMuny.primary10,
          primary20: AppColorsMuny.primary20,
          primary50: AppColorsMuny.primary50,
          primary80: AppColorsMuny.primary80,
          primary90: AppColorsMuny.primary90,
          secondary10: AppColorsMuny.secondary10,
          secondary20: AppColorsMuny.secondary20,
          secondary50: AppColorsMuny.secondary50,
          secondary80: AppColorsMuny.secondary80,
          secondary90: AppColorsMuny.secondary90,
        );
    }
  }
}

/// Only the tones the roles above actually use, pulled from whichever
/// brand's Layer 0 class is active. Keeps [ColorTokens] from repeating a
/// switch-on-brand for every single role.
class _BrandPalette {
  const _BrandPalette({
    required this.primary10,
    required this.primary20,
    required this.primary50,
    required this.primary80,
    required this.primary90,
    required this.secondary10,
    required this.secondary20,
    required this.secondary50,
    required this.secondary80,
    required this.secondary90,
  });

  final Color primary10;
  final Color primary20;
  final Color primary50;
  final Color primary80;
  final Color primary90;
  final Color secondary10;
  final Color secondary20;
  final Color secondary50;
  final Color secondary80;
  final Color secondary90;
}
