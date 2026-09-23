import 'package:flutter_test/flutter_test.dart';

import 'package:coursebliz_ui8/core/translations/app_translations.dart';
import 'package:coursebliz_ui8/main.dart';

void main() {
  testWidgets('App boots and shows the home screen', (
    WidgetTester tester,
  ) async {
    await AppTranslations.load();
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to CourseBliz'), findsOneWidget);
  });
}
