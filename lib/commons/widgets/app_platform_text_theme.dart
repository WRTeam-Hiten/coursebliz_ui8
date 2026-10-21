// ────────────────────────────────────────────────────────────────
// AppPlatformTextTheme
// Draws its subtree with the platform-font scale (AppTextTheme
// .platformTextTheme) instead of the app's Figma scale: the sign-in,
// create-account, reset-link and onboarding screens and the forgot-password
// sheet are drawn in the platform's font. The scale is laid over the same
// Material typography ThemeData puts under the app's own text theme, and in
// Urdu it falls back to Google Sans Flex and then Noto Naskh Arabic.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_text_theme.dart';

/// Gives [child] the platform-font text theme.
class AppPlatformTextTheme extends StatelessWidget {
  /// Wraps [child] in the platform-font text theme.
  const AppPlatformTextTheme({required this.child, super.key});

  /// The subtree drawn with the platform-font scale.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typography = theme.brightness == Brightness.dark
        ? theme.typography.white
        : theme.typography.black;
    final onSurface = theme.colorScheme.onSurface;
    final textTheme = typography.merge(
      AppTextTheme.platformTextTheme.apply(
        bodyColor: onSurface,
        displayColor: onSurface,
        fontFamilyFallback: AppTextTheme.platformFontFamilyFallback(
          Localizations.localeOf(context),
        ),
      ),
    );
    return Theme(
      data: theme.copyWith(textTheme: textTheme),
      child: child,
    );
  }
}
