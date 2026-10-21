// ────────────────────────────────────────────────────────────────
// App
// The GetMaterialApp: the light and dark themes of the shipped brand
// (AppBrand.shipped), the theme mode
// loaded at start-up, the translations and locales (Urdu mirrors the layout),
// the routes, and a builder that matches the status bar icons to the theme and
// lets the Dark Mode switch pour the new theme out of itself (AppThemeWave).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/commons/widgets/app_theme_wave.dart';
import 'package:foxora/core/localization/app_translations.dart';
import 'package:foxora/core/routes/app_pages.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_brand.dart';
import 'package:foxora/core/theme/app_text_theme.dart';
import 'package:foxora/core/theme/app_theme.dart';
import 'package:foxora/core/theme/app_theme_controller.dart';
import 'package:get/get.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // The language in use (GetMaterialApp has not set Get.locale on the
    // first build); the theme is rebuilt whenever it switches.
    final fontFamilyFallback = AppTextTheme.baseFontFamilyFallback(
      Get.locale ?? AppTranslations.initialLocale,
    );
    // One switch, AppBrand.shipped, picks the brand of both themes.
    final light = AppTheme.light(AppBrand.shipped, fontFamilyFallback);
    final dark = AppTheme.dark(AppBrand.shipped, fontFamilyFallback);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: AppSnackbar.messengerKey,
      theme: light,
      darkTheme: dark,
      themeMode: AppThemeController.initialMode,
      // Switching the theme pours the new one out of the Dark Mode switch.
      builder: (context, child) {
        // The status bar icons every screen starts with: dark on the light
        // theme, light on the dark one. A screen that sets its own (Home, the
        // splash, the video screens) overrides this; without it a screen would
        // keep the icons the last one left, such as white on a white header.
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
            statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          ),
          child: AppThemeWave(
            light: light,
            dark: dark,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      translations: AppTranslations(),
      locale: AppTranslations.initialLocale,
      fallbackLocale: AppTranslations.enLocale,
      // Urdu reads right to left: these give it its text direction and the
      // Material strings, so the whole layout mirrors when it is picked.
      supportedLocales: AppTranslations.supportedLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
