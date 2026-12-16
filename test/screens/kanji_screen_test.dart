import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/kanji_screen.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('KanjiScreen shows title', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: KanjiScreen()));
    await tester.pump();
    expect(find.text('Kanji N5'), findsOneWidget);
  });

  testWidgets('KanjiScreen renders kanji list', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: KanjiScreen()));
    await tester.pump();
    expect(find.byType(ExpansionTile), findsWidgets);
    expect(find.text('一'), findsWidgets);
  });
}