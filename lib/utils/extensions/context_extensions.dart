// ────────────────────────────────────────────────────────────────
// Context accessors
// The one way widgets read styling and layout facts: the theme, its color
// scheme and custom roles, the text theme, the brightness, the reading
// direction, the device class, and the padding a scroll view needs to clear
// the system navigation area.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_colors_extension.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// Theme and layout shortcuts on [BuildContext].
extension ThemeContextX on BuildContext {
  /// The ambient [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// The ambient Material 3 [ColorScheme].
  ColorScheme get colors => Theme.of(this).colorScheme;

  /// The app's custom color roles ([AppColorsExtension]).
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;

  /// The ambient [TextTheme].
  TextTheme get text => Theme.of(this).textTheme;

  /// Whether the ambient theme is dark.
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Whether the layout reads right to left.
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  /// Whether the device is a tablet: shortest side of at least 600.
  bool get isTablet => MediaQuery.sizeOf(this).shortestSide >= _tabletMinSide;

  /// Padding for a scroll view's content: [horizontal] at the sides, [top]
  /// above, and [bottom] plus the system navigation inset below, so the last
  /// item scrolls clear of the gesture bar.
  EdgeInsetsDirectional scrollPadding({
    double horizontal = AppSpacing.screenH,
    double top = AppSpacing.s4,
    double bottom = AppSpacing.s4,
  }) => EdgeInsetsDirectional.fromSTEB(
    horizontal,
    top,
    horizontal,
    bottom + MediaQuery.paddingOf(this).bottom,
  );

  /// Closes the keyboard by removing focus from the focused field.
  void hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
}

const double _tabletMinSide = 600;
