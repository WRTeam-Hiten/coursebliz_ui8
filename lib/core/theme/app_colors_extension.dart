// ────────────────────────────────────────────────────────────────
// AppColorsExtension
// The color roles Material's ColorScheme has no slot for: the extra outline
// levels, Success and Warning, and the fixed colors drawn the same in both
// themes. Every role has a designed value in light and in dark (the fixed
// roles and the Success/Warning fills are the same tone in both on purpose).
// Read through `context.appColors` (utils/extensions/context_extensions.dart).
//
// To add a role: add the field and its constructor parameter, set it in both
// [AppColorsExtension.light] and [AppColorsExtension.dark], then add it to
// [copyWith] and [lerp].
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_palette.dart';

/// Custom color roles layered on the ColorScheme as a [ThemeExtension].
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  /// Creates the extension from explicit colors.
  const AppColorsExtension({
    required this.outlineHigh,
    required this.outlineDim,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.onFixed,
    required this.brandFixed40,
    required this.brandFixed60,
    required this.brandFixed70,
    required this.brandFixed80,
    required this.brandFixed90,
  });

  /// The light theme's roles.
  factory AppColorsExtension.light() => const AppColorsExtension(
    outlineHigh: AppPalette.neutral60,
    outlineDim: AppPalette.neutral80,
    success: AppPalette.success50,
    onSuccess: AppPalette.success90,
    successContainer: AppPalette.success90,
    onSuccessContainer: AppPalette.success20,
    warning: AppPalette.warning50,
    onWarning: AppPalette.warning90,
    warningContainer: AppPalette.warning90,
    onWarningContainer: AppPalette.warning20,
    onFixed: AppPalette.neutral100,
    brandFixed40: AppPaletteBoby.primary40,
    brandFixed60: AppPaletteBoby.primary60,
    brandFixed70: AppPaletteBoby.primary70,
    brandFixed80: AppPaletteBoby.primary80,
    brandFixed90: AppPaletteBoby.primary90,
  );

  /// The dark theme's roles.
  factory AppColorsExtension.dark() => const AppColorsExtension(
    outlineHigh: AppPalette.neutral40,
    outlineDim: AppPalette.neutral20,
    success: AppPalette.success50,
    onSuccess: AppPalette.success90,
    successContainer: AppPalette.success10,
    onSuccessContainer: AppPalette.success90,
    warning: AppPalette.warning50,
    onWarning: AppPalette.warning90,
    warningContainer: AppPalette.warning10,
    onWarningContainer: AppPalette.warning90,
    onFixed: AppPalette.neutral100,
    brandFixed40: AppPaletteBoby.primary40,
    brandFixed60: AppPaletteBoby.primary60,
    brandFixed70: AppPaletteBoby.primary70,
    brandFixed80: AppPaletteBoby.primary80,
    brandFixed90: AppPaletteBoby.primary90,
  );

  // ── outline ──
  /// A stronger outline than ColorScheme.outline.
  final Color outlineHigh;

  /// A softer outline than ColorScheme.outlineVariant (sheet and bar top lines).
  final Color outlineDim;

  // ── success ──
  /// Success fill (a completed state).
  final Color success;

  /// Content on [success].
  final Color onSuccess;

  /// A soft success surface.
  final Color successContainer;

  /// Content on [successContainer].
  final Color onSuccessContainer;

  // ── warning ──
  /// Warning fill (ratings, streaks).
  final Color warning;

  /// Content on [warning].
  final Color onWarning;

  /// A soft warning surface.
  final Color warningContainer;

  /// Content on [warningContainer].
  final Color onWarningContainer;

  // ── fixed ──
  /// White content on a surface that looks the same in both themes (the brand header, a video, the certificate).
  final Color onFixed;

  /// The shipped brand's Primary 40, the same in both themes (certificate background).
  final Color brandFixed40;

  /// The shipped brand's Primary 60, the same in both themes.
  final Color brandFixed60;

  /// The shipped brand's Primary 70, the same in both themes.
  final Color brandFixed70;

  /// The shipped brand's Primary 80, the same in both themes.
  final Color brandFixed80;

  /// The shipped brand's Primary 90, the same in both themes.
  final Color brandFixed90;

  @override
  AppColorsExtension copyWith({
    Color? outlineHigh,
    Color? outlineDim,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? onFixed,
    Color? brandFixed40,
    Color? brandFixed60,
    Color? brandFixed70,
    Color? brandFixed80,
    Color? brandFixed90,
  }) {
    return AppColorsExtension(
      outlineHigh: outlineHigh ?? this.outlineHigh,
      outlineDim: outlineDim ?? this.outlineDim,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      onFixed: onFixed ?? this.onFixed,
      brandFixed40: brandFixed40 ?? this.brandFixed40,
      brandFixed60: brandFixed60 ?? this.brandFixed60,
      brandFixed70: brandFixed70 ?? this.brandFixed70,
      brandFixed80: brandFixed80 ?? this.brandFixed80,
      brandFixed90: brandFixed90 ?? this.brandFixed90,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      outlineHigh: Color.lerp(outlineHigh, other.outlineHigh, t)!,
      outlineDim: Color.lerp(outlineDim, other.outlineDim, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      onFixed: Color.lerp(onFixed, other.onFixed, t)!,
      brandFixed40: Color.lerp(brandFixed40, other.brandFixed40, t)!,
      brandFixed60: Color.lerp(brandFixed60, other.brandFixed60, t)!,
      brandFixed70: Color.lerp(brandFixed70, other.brandFixed70, t)!,
      brandFixed80: Color.lerp(brandFixed80, other.brandFixed80, t)!,
      brandFixed90: Color.lerp(brandFixed90, other.brandFixed90, t)!,
    );
  }
}
