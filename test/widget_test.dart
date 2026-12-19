import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_plugin_lab/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows title, student name and both plugin sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Explore Plugins in Flutter'), findsWidgets);
    expect(find.text('Hilal Adam'), findsOneWidget);
    expect(find.text('Open Flutter Website'), findsOneWidget);
    expect(find.text('Save Data'), findsOneWidget);
    expect(find.text('Load Data'), findsOneWidget);
  });

  testWidgets('Load before saving shows No Data', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Load Data'));
    await tester.pumpAndSettle();

    expect(find.text('Stored Value: No Data'), findsOneWidget);
  });

  testWidgets('Save then Load shows the stored text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Hello plugins');
    await tester.tap(find.text('Save Data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Load Data'));
    await tester.pumpAndSettle();

    expect(find.text('Stored Value: Hello plugins'), findsOneWidget);
  });
}
