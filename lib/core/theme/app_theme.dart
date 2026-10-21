// ────────────────────────────────────────────────────────────────
// AppTheme
// Builds ThemeData.light / .dark from the ColorScheme (AppColorScheme), the
// custom roles (AppColorsExtension) and the type scale (AppTextTheme), plus a
// component theme for every standard Material widget, so a Material widget
// dropped into a screen already looks like the app: pill buttons, the Figma
// type, AppRadius corners and the scheme's colors.
//
// The app's own screens are built from custom widgets that set their styling
// themselves. The component themes leave every value those widgets rely on at
// its Material default (no input content padding, fill or per-state borders;
// no tooltip styling), so they change nothing already on screen.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_brand.dart';
import 'package:foxora/core/theme/app_color_scheme.dart';
import 'package:foxora/core/theme/app_colors_extension.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/core/theme/app_text_theme.dart';

abstract final class AppTheme {
  /// The light theme of [brand]. [fontFamilyFallback] is the fallback of the
  /// platform-font styles (the snackbar); see
  /// [AppTextTheme.platformFontFamilyFallback].
  static ThemeData light([
    AppBrand brand = AppBrand.shipped,
    List<String>? fontFamilyFallback,
  ]) => _build(
    AppColorScheme.lightScheme(brand),
    AppColorsExtension.light(),
    fontFamilyFallback,
  );

  /// The dark theme of [brand]; see [light].
  static ThemeData dark([
    AppBrand brand = AppBrand.shipped,
    List<String>? fontFamilyFallback,
  ]) => _build(
    AppColorScheme.darkScheme(brand),
    AppColorsExtension.dark(),
    fontFamilyFallback,
  );

  // A standard button's padding (Figma's pill: 24 / 16) and minimum size.
  static const EdgeInsetsGeometry _buttonPadding =
      EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s6,
        vertical: AppSpacing.s4,
      );
  static const Size _buttonMinSize = Size(64, 48);
  static const OutlinedBorder _pill = StadiumBorder();
  static const double _flat = 0;
  static const double _navigationBarHeight = 72;

  static ThemeData _build(
    ColorScheme colors,
    AppColorsExtension appColors,
    List<String>? fontFamilyFallback,
  ) {
    final text = AppTextTheme.build(colors.onSurface);
    final buttonText = text.titleMedium;

    return ThemeData(
      useMaterial3: true,
      brightness: colors.brightness,
      colorScheme: colors,
      extensions: [appColors],
      scaffoldBackgroundColor: colors.surface,
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surfaceContainerLowest,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: _flat,
        scrolledUnderElevation: _flat,
        centerTitle: false,
        titleTextStyle: text.titleMedium,
      ),
      // Only the base border and the text styles: the app's collapsed fields
      // set their own border and no padding, and a themed fill, padding or
      // per-state border would apply to them as well.
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: appColors.outlineDim),
        ),
        hintStyle: text.labelLarge?.copyWith(color: colors.onSurfaceVariant),
        labelStyle: text.labelLarge?.copyWith(color: colors.onSurfaceVariant),
        floatingLabelStyle: text.labelMedium?.copyWith(color: colors.primary),
        helperStyle: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        errorStyle: text.bodySmall?.copyWith(color: colors.error),
        prefixIconColor: colors.onSurfaceVariant,
        suffixIconColor: colors.onSurfaceVariant,
      ),
      // The dark "Enroll Now" pill.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.inverseSurface,
          foregroundColor: colors.onInverseSurface,
          disabledBackgroundColor: colors.surfaceContainerHigh,
          disabledForegroundColor: colors.onSurfaceVariant,
          textStyle: buttonText,
          padding: _buttonPadding,
          minimumSize: _buttonMinSize,
          shape: _pill,
        ),
      ),
      // The brand pill.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.surfaceContainerHigh,
          disabledForegroundColor: colors.onSurfaceVariant,
          elevation: _flat,
          shadowColor: Colors.transparent,
          textStyle: buttonText,
          padding: _buttonPadding,
          minimumSize: _buttonMinSize,
          shape: _pill,
        ),
      ),
      // The light outlined "Free Preview" pill.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surfaceContainerLow,
          foregroundColor: colors.onSurface,
          disabledForegroundColor: colors.onSurfaceVariant,
          side: BorderSide(color: colors.surfaceDim),
          textStyle: buttonText,
          padding: _buttonPadding,
          minimumSize: _buttonMinSize,
          shape: _pill,
        ),
      ),
      // Text links. Leaves overlay, side and elevation alone: the text
      // selection toolbar's buttons are TextButtons that set every other
      // value themselves.
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: text.labelLarge,
          shape: _pill,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surfaceBright,
        surfaceTintColor: Colors.transparent,
        elevation: _flat,
        modalElevation: _flat,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xxl),
          ),
        ),
        showDragHandle: false,
        clipBehavior: Clip.antiAlias,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
        ),
        titleTextStyle: text.titleMedium?.copyWith(color: colors.onSurface),
        contentTextStyle: text.bodyMedium?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceContainerLow,
        selectedColor: colors.primary,
        disabledColor: colors.surfaceContainerHigh,
        labelStyle: text.labelLarge?.copyWith(color: colors.onSurface),
        secondaryLabelStyle: text.labelLarge?.copyWith(
          color: colors.onPrimary,
        ),
        side: BorderSide(color: colors.surfaceDim),
        shape: const StadiumBorder(),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s3,
          vertical: AppSpacing.s2,
        ),
        checkmarkColor: colors.onPrimary,
        showCheckmark: false,
      ),
      // Material's own values (outlineVariant, 1 thick, 16 of space), stated
      // so the dividers the app draws keep them.
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: AppStroke.thin,
        space: AppSpacing.s4,
      ),
      // Floating, so a message clears the bottom bars it shows above. The
      // message is drawn in the platform font.
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.inverseSurface,
        contentTextStyle: AppTextTheme.platformTextTheme.bodyMedium?.copyWith(
          color: colors.onInverseSurface,
          fontFamilyFallback: fontFamilyFallback,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xs),
        ),
        side: BorderSide(color: colors.onSurfaceVariant),
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primary
              : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(colors.onPrimary),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primary
              : colors.onSurfaceVariant,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.onPrimary
              : colors.surfaceContainerLowest,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primary
              : colors.surfaceContainerHigh,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colors.onSurface,
        unselectedLabelColor: colors.onSurfaceVariant,
        labelStyle: text.titleSmall,
        unselectedLabelStyle: text.titleSmall,
        indicatorColor: colors.primary,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: appColors.outlineDim,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.primaryContainer,
        elevation: _flat,
        height: _navigationBarHeight,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelSmall?.copyWith(
            color: states.contains(WidgetState.selected)
                ? colors.onSurface
                : colors.onSurfaceVariant,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: AppIconSize.s24,
            color: states.contains(WidgetState.selected)
                ? colors.primary
                : colors.onSurfaceVariant,
          ),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.surfaceContainer,
        circularTrackColor: Colors.transparent,
        linearMinHeight: AppSpacing.s1,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      // Material's tooltip styling is kept: the app's tooltips are drawn with
      // it (its size follows the platform). The theme only sets how a tooltip
      // is triggered.
      tooltipTheme: const TooltipThemeData(
        triggerMode: TooltipTriggerMode.longPress,
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: _flat,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
    );
  }
}
