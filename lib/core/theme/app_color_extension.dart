import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// LAYER 2 — Custom tokens for roles Material's [ColorScheme] has no slot
/// for: Success, Warning, and the extra outline levels our designs use.
///
/// These families are shared by every brand (see `app_colors.dart`), so
/// unlike [ColorTokens] this extension does NOT take an [AppBrand] — it
/// only ever needs [AppColorExtension.light] or [AppColorExtension.dark].
///
/// To add a new custom token: add the field, add it to the constructor,
/// set it in both [light] and [dark], then add it to [copyWith] and [lerp].
@immutable
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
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
  });

  // ── outline ──
  final Color outlineHigh;
  final Color outlineDim;

  // ── success ──
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  // ── warning ──
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;

  factory AppColorExtension.light() => const AppColorExtension(
    outlineHigh: AppColors.neutral60,
    outlineDim: AppColors.neutral80,
    success: AppColors.success50,
    onSuccess: AppColors.success90,
    successContainer: AppColors.success90,
    onSuccessContainer: AppColors.success20,
    warning: AppColors.warning50,
    onWarning: AppColors.warning90,
    warningContainer: AppColors.warning90,
    onWarningContainer: AppColors.warning20,
  );

  factory AppColorExtension.dark() => const AppColorExtension(
    outlineHigh: AppColors.neutral40,
    outlineDim: AppColors.neutral20,
    success: AppColors.success50,
    onSuccess: AppColors.success90,
    successContainer: AppColors.success10,
    onSuccessContainer: AppColors.success90,
    warning: AppColors.warning50,
    onWarning: AppColors.warning90,
    warningContainer: AppColors.warning10,
    onWarningContainer: AppColors.warning90,
  );

  @override
  AppColorExtension copyWith({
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
  }) {
    return AppColorExtension(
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
    );
  }

  @override
  AppColorExtension lerp(ThemeExtension<AppColorExtension>? other, double t) {
    if (other is! AppColorExtension) return this;
    return AppColorExtension(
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
    );
  }
}

extension AppColorExtensionX on BuildContext {
  AppColorExtension get appColorExtension =>
      Theme.of(this).extension<AppColorExtension>()!;
}
