import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'commons/widgets/theme_wave.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_brand.dart';
import 'core/theme/app_text_theme.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'features/favorite_courses/controllers/favorites_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  // Installs its own binding, so it runs before ensureInitialized.
  DevicePreview.enable(
    enabled: kIsWeb, // web: device preview; Android / iOS: normal app
    toolbar: const DevicePreviewToolbar(appName: 'Coursebliz'),
  );
  // The browser reports a Mac's or phone's Reduce motion as "disable
  // animations", which would switch every spring off in the preview, so the
  // preview keeps animations on whatever the host asks for. Null off the web.
  await DevicePreview.maybeController?.update(
    (simulation) => simulation.copyWith(
      accessibility: const SimulatedAccessibilityFeatures(
        disableAnimations: false,
        reduceMotion: false,
      ),
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppTranslations.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // The language in use (GetMaterialApp has not set Get.locale yet on the
    // first build); the theme is rebuilt whenever it switches.
    final fontFamilyFallback = AppTextTheme.baseFontFamilyFallback(
      Get.locale ?? AppTranslations.initialLocale,
    );
    // Every Figma screen is built on the Boby brand mode.
    final light = AppTheme.light(AppBrand.boby, fontFamilyFallback);
    final dark = AppTheme.dark(AppBrand.boby, fontFamilyFallback);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: light,
      darkTheme: dark,
      themeMode: ThemeMode.system,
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
          child: ThemeWave(
            light: light,
            dark: dark,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      initialBinding: BindingsBuilder(() {
        Get.put(FavoritesController(), permanent: true);
      }),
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
