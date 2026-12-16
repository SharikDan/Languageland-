import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/widgets/level_up_dialog.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('LevelUpDialog shows level number and button', (tester) async {
    await tester.pumpWidget(wrapWithApp(const LevelUpDialog(level: 5)));
    await tester.pump();

    expect(find.text('🎉 Level Up!'), findsOneWidget);
    expect(find.text('You reached level 5!'), findsOneWidget);
    expect(find.text('Awesome!'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);
  });

  testWidgets('LevelUpDialog handles large level numbers', (tester) async {
    await tester.pumpWidget(wrapWithApp(const LevelUpDialog(level: 999)));
    await tester.pump();
    expect(find.textContaining('999'), findsWidgets);
  });
}