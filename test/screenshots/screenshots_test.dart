// ────────────────────────────────────────────────────────────────
// Screenshots
// Renders the main screens in light and dark mode to PNG files for the
// documentation and the item page. Skipped in a normal `flutter test`; run:
//
//   flutter test test/screenshots --update-goldens --dart-define=SCREENSHOTS=true
//
// The images land in test/screenshots/goldens/ (414 × 896 at 2×).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxora/app.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_routes.dart';

const bool _enabled = bool.fromEnvironment('SCREENSHOTS');

/// The screens shown in the documentation, in the order of the main flow.
const List<String> _routes = [
  AppRoutes.onboarding,
  AppRoutes.login,
  AppRoutes.createAccount,
  AppRoutes.allCategories,
  AppRoutes.categoryCourses,
  AppRoutes.courseDetails,
  AppRoutes.checkout,
  AppRoutes.myCourse,
  AppRoutes.myStreak,
  AppRoutes.instructorDetails,
  AppRoutes.ratingsReviews,
  AppRoutes.notifications,
  AppRoutes.purchaseHistory,
  AppRoutes.favoriteCourses,
  AppRoutes.assignmentsQuizzes,
  AppRoutes.resources,
];

String _fileName(String route) => route.substring(1).replaceAll('-', '_');

/// Lets images and SVGs finish decoding (that happens off the fake clock).
Future<void> _waitForImages(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 250)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  for (final brightness in Brightness.values) {
    final mode = brightness.name;
    final device = TestDevice(
      name: 'screenshot $mode',
      size: const Size(828, 1792),
      brightness: brightness,
    );

    Future<void> shoot(
      WidgetTester tester,
      String route,
      String file, {
      Object? arguments,
    }) async {
      await pumpApp(tester, route: route, arguments: arguments, device: device);
      tester.view.devicePixelRatio = 2;
      await pumpFor(tester, const Duration(seconds: 1));
      await _waitForImages(tester);
      await expectLater(
        find.byType(App),
        matchesGoldenFile('goldens/${mode}_$file.png'),
      );
      await unpumpApp(tester);
    }

    group(mode, () {
      for (final tab in HomeNavTab.values) {
        testWidgets('home ${tab.name}', skip: !_enabled, (tester) async {
          await shoot(
            tester,
            AppRoutes.home,
            'home_${tab.name == 'myLearning' ? 'my_learning' : tab.name}',
            arguments: tab,
          );
        });
      }
      for (final route in _routes) {
        final entry = testRoutes.firstWhere((r) => r.route == route);
        testWidgets(route, skip: !_enabled, (tester) async {
          final arguments = await tester.runAsync<Object?>(entry.arguments);
          await shoot(tester, route, _fileName(route), arguments: arguments);
        });
      }
    });
  }
}
