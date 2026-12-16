import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/settings_screen.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('SettingsScreen shows title and switches', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pump();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.byType(Switch), findsWidgets);
  });

  testWidgets('SettingsScreen toggles dark theme', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pump();

    final before = AppState.isDarkMode;
    await tester.tap(find.byType(Switch).first);
    await tester.pump();
    expect(AppState.isDarkMode, !before);
  });
}