import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/kana_screen.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('KanaScreen builds without exceptions', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: KanaScreen(initialMode: 'hiragana'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(KanaScreen), findsOneWidget);
  });

  testWidgets('KanaScreen shows question counter', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: KanaScreen(initialMode: 'hiragana'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.textContaining('Question'), findsWidgets);
  });
}