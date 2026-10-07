import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_brand.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'features/favorite_courses/controllers/favorites_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppTranslations.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // Every Figma screen is built on the Boby brand mode.
      theme: AppTheme.light(AppBrand.boby),
      darkTheme: AppTheme.dark(AppBrand.boby),
      themeMode: ThemeMode.system,
      initialBinding: BindingsBuilder(() {
        Get.put(FavoritesController(), permanent: true);
      }),
      translations: AppTranslations(),
      locale: AppTranslations.enLocale,
      fallbackLocale: AppTranslations.enLocale,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
