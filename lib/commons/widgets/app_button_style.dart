// ────────────────────────────────────────────────────────────────
// AppButton styles
// Internal to AppButton (not exported from the widgets barrel): the variants,
// the colors each one takes enabled and disabled, and the padding, shape, icon
// size and squeeze of the three button sizes.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// The look of an AppButton, one per named constructor. Internal to
/// AppButton.
enum AppButtonVariant {
  /// The brand-filled pill.
  primary,

  /// The inverse-surface pill.
  dark,

  /// The light pill with a grey outline.
  secondary,

  /// The brand-container pill.
  tonal,

  /// The plain grey pill.
  pill,

  /// The lowest-fill pill with a dim outline.
  outlined,

  /// The 14-radius light button.
  medium,

  /// The 8-radius card button in the brand container.
  small,

  /// The 8-radius card button with a dim outline.
  smallOutlined,

  /// The 8-radius brand-filled card button.
  smallPrimary,
}

/// Fill, label and outline colors of a variant in its enabled or disabled
/// state. Internal to AppButton.
class AppButtonColors {
  /// Colors as given; a null [border] draws no outline.
  const AppButtonColors({
    required this.fill,
    required this.foreground,
    this.border,
  });

  /// The colors of [variant] from the theme, enabled or disabled.
  factory AppButtonColors.resolve(
    BuildContext context,
    AppButtonVariant variant, {
    required bool enabled,
  }) {
    final colors = context.colors;
    final outlineDim = context.appColors.outlineDim;
    final grey = AppButtonColors(
      fill: colors.surfaceDim,
      foreground: colors.onSurfaceVariant,
    );

    return switch (variant) {
      AppButtonVariant.primary =>
        enabled
            ? AppButtonColors(
                fill: colors.primary,
                foreground: colors.onPrimary,
              )
            : grey,
      AppButtonVariant.dark =>
        enabled
            ? AppButtonColors(
                fill: colors.inverseSurface,
                foreground: colors.onInverseSurface,
              )
            : grey,
      AppButtonVariant.tonal =>
        enabled
            ? AppButtonColors(
                fill: colors.primaryContainer,
                foreground: colors.primary,
              )
            : grey,
      AppButtonVariant.pill => grey,
      AppButtonVariant.secondary => AppButtonColors(
        fill: colors.surfaceContainerLow,
        foreground: colors.onSurface,
        border: colors.surfaceDim,
      ),
      AppButtonVariant.outlined => AppButtonColors(
        fill: colors.surfaceContainerLowest,
        foreground: enabled ? colors.onSurface : colors.onSurfaceVariant,
        border: outlineDim,
      ),
      AppButtonVariant.medium => AppButtonColors(
        fill: colors.surfaceContainerLow,
        foreground: colors.onSurface,
      ),
      AppButtonVariant.small => AppButtonColors(
        fill: colors.primaryContainer,
        foreground: colors.primary,
      ),
      AppButtonVariant.smallOutlined => AppButtonColors(
        fill: colors.surfaceContainerLow,
        foreground: colors.onSurface,
        border: outlineDim,
      ),
      AppButtonVariant.smallPrimary => AppButtonColors(
        fill: colors.primary,
        foreground: colors.onPrimary,
      ),
    };
  }

  /// The button's fill at rest.
  final Color fill;

  /// The label, icon and spinner color.
  final Color foreground;

  /// The outline color; null draws none.
  final Color? border;
}

/// Padding, shape, icon size and squeeze of each size of button. Internal to
/// AppButton.
enum AppButtonSize {
  /// The full-width pill: 24 / 16 padding, 20 icon.
  pill(
    padding: EdgeInsetsDirectional.symmetric(
      horizontal: AppSpacing.s6,
      vertical: AppSpacing.s4,
    ),
    iconSize: AppIconSize.s20,
    pressScale: AppMotion.pressScaleWide,
  ),

  /// The 14-radius button: 12 padding, 24 icon.
  medium(
    padding: EdgeInsetsDirectional.all(AppSpacing.s3),
    iconSize: AppIconSize.s24,
    pressScale: AppMotion.pressScaleWide,
  ),

  /// The 8-radius card button: 16 / 12 padding, 18 icon.
  small(
    padding: EdgeInsetsDirectional.symmetric(
      horizontal: AppSpacing.s4,
      vertical: AppSpacing.s3,
    ),
    iconSize: AppIconSize.s18,
    pressScale: AppMotion.pressScale,
  );

  const AppButtonSize({
    required this.padding,
    required this.iconSize,
    required this.pressScale,
  });

  /// The size [variant] is drawn at.
  factory AppButtonSize.of(AppButtonVariant variant) => switch (variant) {
    AppButtonVariant.medium => medium,
    AppButtonVariant.small ||
    AppButtonVariant.smallOutlined ||
    AppButtonVariant.smallPrimary => small,
    _ => pill,
  };

  /// The radius a card button's corners round to while it is held.
  static const double _smallPressRadius = 18;

  /// The padding around the label.
  final EdgeInsetsGeometry padding;

  /// The trailing icon's size.
  final double iconSize;

  /// How far the button squeezes while held.
  final double pressScale;

  /// The button's outline shape, outlined in [border] when given, at
  /// [pressAmount] of a press.
  ShapeBorder shape(Color? border, double pressAmount) {
    final side = border == null ? BorderSide.none : BorderSide(color: border);
    return switch (this) {
      pill => StadiumBorder(side: side),
      medium => RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.mdPlus),
        side: side,
      ),
      // Only the squeeze rounds the corners; the rebound past the button's
      // size keeps them at their resting radius.
      small => RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          lerpDouble(
            AppRadius.sm,
            _smallPressRadius,
            pressAmount.clamp(0.0, 1.0),
          )!,
        ),
        side: side,
      ),
    };
  }
}
