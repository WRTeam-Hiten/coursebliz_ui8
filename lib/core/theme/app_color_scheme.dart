import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_brand.dart';
import 'package:foxora/core/theme/app_palette.dart';

/// LAYER 1 — Semantic Material 3 [ColorScheme].
///
/// Turns the raw tones from Layer 0 (`app_colors.dart`) into the roles
/// Flutter's Material widgets actually read (`colorScheme.primary`,
/// `colorScheme.surfaceContainerHigh`, ...). No hex values live here —
/// every field below is a reference to an `AppPalette`/`AppPalette<Brand>`
/// constant.
///
/// [lightScheme] and [darkScheme] both take the active [AppBrand] because
/// Primary/Secondary are the only tones that differ between brands; every
/// other role (surface, outline, error, ...) comes from the shared families
/// in [AppPalette] and doesn't need a brand.
class AppColorScheme {
  AppColorScheme._();

  static ColorScheme lightScheme([AppBrand brand = AppBrand.shipped]) {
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
      error: AppPalette.error50,
      onError: AppPalette.error90,
      errorContainer: AppPalette.error90,
      onErrorContainer: AppPalette.error20,

      // Surface
      surface: AppPalette.neutral90,
      onSurface: AppPalette.neutral10,
      surfaceBright: AppPalette.neutral100,
      surfaceDim: AppPalette.neutral80,

      // Surface containers
      surfaceContainerLowest: AppPalette.neutral100,
      surfaceContainerLow: AppPalette.neutral90,
      surfaceContainer: AppPalette.neutral80,
      surfaceContainerHigh: AppPalette.neutral70,
      surfaceContainerHighest: AppPalette.neutral60,

      // Utility
      onSurfaceVariant: AppPalette.neutral60,
      outline: AppPalette.neutral70,
      outlineVariant: AppPalette.neutral80,
      shadow: AppPalette.neutral0,
      scrim: AppPalette.neutral0,

      // Inverse
      inverseSurface: AppPalette.neutral10,
      onInverseSurface: AppPalette.neutral90,
      inversePrimary: p.primary80,

      // Surface tint
      surfaceTint: p.primary50,
    );
  }

  static ColorScheme darkScheme([AppBrand brand = AppBrand.shipped]) {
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
      primaryFixed: AppPalette.neutral0,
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
      error: AppPalette.error50,
      onError: AppPalette.error90,
      errorContainer: AppPalette.error10,
      onErrorContainer: AppPalette.error90,

      // Surface
      surface: AppPalette.neutral0,
      onSurface: AppPalette.neutral100,
      surfaceBright: AppPalette.neutral0,
      surfaceDim: AppPalette.neutral10,

      // Surface containers
      surfaceContainerLowest: AppPalette.neutral10,
      surfaceContainerLow: AppPalette.neutral20,
      surfaceContainer: AppPalette.neutral30,
      surfaceContainerHigh: AppPalette.neutral30,
      surfaceContainerHighest: AppPalette.neutral40,

      // Utility
      onSurfaceVariant: AppPalette.neutral60,
      outline: AppPalette.neutral30,
      outlineVariant: AppPalette.neutral20,
      shadow: AppPalette.neutral0,
      scrim: AppPalette.neutral0,

      // Inverse
      inverseSurface: AppPalette.neutral90,
      onInverseSurface: AppPalette.neutral20,
      inversePrimary: p.primary20,

      // Surface tint
      surfaceTint: p.primary50,
    );
  }

  static _BrandPalette _paletteFor(AppBrand brand) {
    switch (brand) {
      case AppBrand.defaultBrand:
        return const _BrandPalette(
          primary10: AppPaletteDefault.primary10,
          primary20: AppPaletteDefault.primary20,
          primary50: AppPaletteDefault.primary50,
          primary80: AppPaletteDefault.primary80,
          primary90: AppPaletteDefault.primary90,
          secondary10: AppPaletteDefault.secondary10,
          secondary20: AppPaletteDefault.secondary20,
          secondary50: AppPaletteDefault.secondary50,
          secondary80: AppPaletteDefault.secondary80,
          secondary90: AppPaletteDefault.secondary90,
        );
      case AppBrand.boby:
        return const _BrandPalette(
          primary10: AppPaletteBoby.primary10,
          primary20: AppPaletteBoby.primary20,
          primary50: AppPaletteBoby.primary50,
          primary80: AppPaletteBoby.primary80,
          primary90: AppPaletteBoby.primary90,
          secondary10: AppPaletteBoby.secondary10,
          secondary20: AppPaletteBoby.secondary20,
          secondary50: AppPaletteBoby.secondary50,
          secondary80: AppPaletteBoby.secondary80,
          secondary90: AppPaletteBoby.secondary90,
        );
      case AppBrand.muny:
        return const _BrandPalette(
          primary10: AppPaletteMuny.primary10,
          primary20: AppPaletteMuny.primary20,
          primary50: AppPaletteMuny.primary50,
          primary80: AppPaletteMuny.primary80,
          primary90: AppPaletteMuny.primary90,
          secondary10: AppPaletteMuny.secondary10,
          secondary20: AppPaletteMuny.secondary20,
          secondary50: AppPaletteMuny.secondary50,
          secondary80: AppPaletteMuny.secondary80,
          secondary90: AppPaletteMuny.secondary90,
        );
    }
  }
}

/// Only the tones the roles above actually use, pulled from whichever
/// brand's Layer 0 class is active. Keeps [AppColorScheme] from repeating a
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
