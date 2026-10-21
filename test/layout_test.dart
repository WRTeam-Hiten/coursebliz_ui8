// ────────────────────────────────────────────────────────────────
// Layout test
// Opens every route, and every sheet other features open, on each test device
// (phone, small phone in dark Urdu at 1.3× text, tablet, landscape phone).
// A RenderFlex overflow or any other exception while the screen loads and
// animates in fails the test.
// ────────────────────────────────────────────────────────────────
import 'package:flutter_test/flutter_test.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';

import 'helpers/pump_app.dart';
import 'helpers/test_routes.dart';

void main() {
  for (final device in testDevices) {
    group(device.name, () {
      for (final entry in testRoutes) {
        testWidgets(entry.route, (tester) async {
          final arguments = await tester.runAsync<Object?>(entry.arguments);
          await pumpApp(
            tester,
            route: entry.route,
            arguments: arguments,
            device: device,
          );
          expect(tester.takeException(), isNull);
          await unpumpApp(tester);
        });
      }

      for (final tab in HomeNavTab.values) {
        testWidgets('home tab ${tab.name}', (tester) async {
          await pumpApp(
            tester,
            route: AppRoutes.home,
            arguments: tab,
            device: device,
          );
          expect(tester.takeException(), isNull);
          await unpumpApp(tester);
        });
      }

      final sheets = <String, Future<Object?> Function()>{
        'billing details sheet': AppNavigator.showBillingDetails,
        'logout sheet': AppNavigator.showLogout,
        'language sheet': AppNavigator.showLanguage,
        'certificates sheet': AppNavigator.showCertificates,
      };
      for (final MapEntry(key: name, value: open) in sheets.entries) {
        testWidgets(name, (tester) async {
          await pumpApp(
            tester,
            route: AppRoutes.home,
            arguments: HomeNavTab.profile,
            device: device,
          );
          open().ignore();
          await pumpFor(tester, const Duration(seconds: 2));
          expect(tester.takeException(), isNull);
          await unpumpApp(tester);
        });
      }

      testWidgets('course filter sheet', (tester) async {
        final listing = await tester.runAsync(
          () => const CourseCatalogRepository().fetchListing(null),
        );
        await pumpApp(
          tester,
          route: AppRoutes.categoryCourses,
          arguments: listing,
          device: device,
        );
        AppNavigator.showCourseFilter(CourseFilter.none).ignore();
        await pumpFor(tester, const Duration(seconds: 2));
        expect(tester.takeException(), isNull);
        await unpumpApp(tester);
      });
    });
  }
}
