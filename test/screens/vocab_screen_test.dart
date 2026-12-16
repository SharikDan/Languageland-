import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/vocab_screen.dart';
import 'package:ayas_languageland/data/vocab_data.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('VocabScreen shows title and search field', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: VocabScreen()));
    await tester.pump();

    expect(find.text('Vocabulary'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('VocabScreen shows first word', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: VocabScreen()));
    await tester.pump();
    expect(find.text(vocabData.first.japanese), findsWidgets);
  });

  testWidgets('VocabScreen filters by romaji', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: VocabScreen()));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'konnichiwa');
    await tester.pump();

    expect(find.text('こんにちは'), findsWidgets);
    expect(find.text('おはよう'), findsNothing);
  });
}