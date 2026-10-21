// ────────────────────────────────────────────────────────────────
// pumpApp
// Pumps the real app (theme, translations, routes) straight onto [route] in a
// given device configuration: logical size, platform brightness, language and
// text scale. The bundled fonts are loaded so text is measured as on a device;
// any overflow or exception while the screen settles fails the test.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxora/app.dart';
import 'package:foxora/core/localization/app_translations.dart';
import 'package:foxora/core/theme/app_theme_controller.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One device setup a screen is checked in.
@immutable
class TestDevice {
  const TestDevice({
    required this.name,
    required this.size,
    this.brightness = Brightness.light,
    this.languageCode = 'en',
    this.textScale = 1,
  });

  final String name;
  final Size size;
  final Brightness brightness;
  final String languageCode;
  final double textScale;

  @override
  String toString() => name;
}

/// The devices every screen is checked in (guide §13.2).
const List<TestDevice> testDevices = [
  TestDevice(name: 'phone light en', size: Size(390, 844)),
  TestDevice(
    name: 'small phone dark ur 1.3x',
    size: Size(360, 780),
    brightness: Brightness.dark,
    languageCode: 'ur',
    textScale: 1.3,
  ),
  TestDevice(name: 'tablet light en', size: Size(820, 1180)),
  TestDevice(
    name: 'landscape phone dark en',
    size: Size(844, 390),
    brightness: Brightness.dark,
  ),
];

bool _fontsLoaded = false;

Future<void> _loadFonts() async {
  if (_fontsLoaded) return;
  Future<ByteData> font(String name) => rootBundle.load('assets/fonts/$name');
  final sans = FontLoader('GoogleSansFlex')
    ..addFont(font('GoogleSansFlex-Variable.ttf'));
  // The auth screens use the platform font (Roboto on Android), which is not
  // bundled; the brand font stands in for it so text is measured close to a
  // device instead of in the square test font.
  final platform = FontLoader('Roboto')
    ..addFont(font('GoogleSansFlex-Variable.ttf'));
  final urdu = FontLoader('NotoNaskhArabic')
    ..addFont(font('NotoNaskhArabic-Variable.ttf'));
  await Future.wait([sans.load(), platform.load(), urdu.load()]);
  _fontsLoaded = true;
}

/// Pumps the app on [route] (with [arguments]) as [device] and lets it settle
/// for [settle]: entrance animations and simulated network delays finish.
Future<void> pumpApp(
  WidgetTester tester, {
  required String route,
  required TestDevice device,
  Object? arguments,
  Duration settle = const Duration(seconds: 3),
}) async {
  SharedPreferences.setMockInitialValues({
    'app_language_code': device.languageCode,
  });
  await tester.runAsync(() async {
    await _loadFonts();
    await AppTranslations.load();
    await AppThemeController.load();
  });

  tester.view
    ..physicalSize = device.size
    ..devicePixelRatio = 1;
  tester.platformDispatcher
    ..platformBrightnessTestValue = device.brightness
    ..textScaleFactorTestValue = device.textScale;
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearAllTestValues();
  });

  await tester.pumpWidget(const App());
  await tester.pump();
  unawaited(Get.offAllNamed<void>(route, arguments: arguments));
  await pumpFor(tester, settle);
}

/// Pumps frames for [duration] in 50 ms steps (the app has looping timers, so
/// it never settles on its own).
Future<void> pumpFor(WidgetTester tester, Duration duration) async {
  const step = Duration(milliseconds: 50);
  for (var elapsed = Duration.zero; elapsed < duration; elapsed += step) {
    await tester.pump(step);
  }
}

/// Takes the app down so its timers are cancelled before the test ends.
Future<void> unpumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
  Get.reset();
}
