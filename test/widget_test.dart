import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:coursebliz_ui8/core/translations/app_translations.dart';
import 'package:coursebliz_ui8/main.dart';

void main() {
  testWidgets('The app opens on the splash and moves on to onboarding', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await AppTranslations.load();
    await tester.pumpWidget(const MyApp());

    // The splash plays for its few seconds on its own clock, which moves on by
    // at most 34 ms a frame, so it takes that many frames of 34 ms to finish;
    // onboarding then fades in over it. Fixed pumps, not pumpAndSettle:
    // onboarding's pager restarts a timer, so the app never settles.
    for (var i = 0; i < 130; i++) {
      await tester.pump(const Duration(milliseconds: 34));
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Get Started'), findsOneWidget);

    // Takes the screens down, which cancels the pager's timer.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
