// ────────────────────────────────────────────────────────────────
// main
// Bootstrap only: the web build runs inside Device Preview, then the
// translations and the saved theme mode load before the first frame, and the
// App starts. The app supports landscape and tablet layouts, so the
// orientation is not locked.
// ────────────────────────────────────────────────────────────────
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxora/app.dart';
import 'package:foxora/core/localization/app_translations.dart';
import 'package:foxora/core/theme/app_theme_controller.dart';

Future<void> main() async {
  // Installs its own binding, so it runs before ensureInitialized.
  DevicePreview.enable(
    enabled: kIsWeb, // web: device preview; Android / iOS: normal app
    toolbar: const DevicePreviewToolbar(appName: 'Foxora'),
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
  await AppTranslations.load();
  await AppThemeController.load();
  runApp(const App());
}
