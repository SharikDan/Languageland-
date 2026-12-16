import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/grammar_screen.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('GrammarScreen shows title in English', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GrammarScreen()));
    await tester.pump();
    expect(find.text('Grammar'), findsOneWidget);
  });

  testWidgets('GrammarScreen shows grammar items', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GrammarScreen()));
    await tester.pump();
    expect(find.byType(ExpansionTile), findsWidgets);
  });

  testWidgets('GrammarScreen switches to Russian', (tester) async {
    AppLoc.lang.value = 'ru';
    await tester.pumpWidget(const MaterialApp(home: GrammarScreen()));
    await tester.pump();
    expect(find.text('Грамматика'), findsOneWidget);
  });
}