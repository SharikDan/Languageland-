import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/quests_screen.dart';
import 'package:ayas_languageland/data/quests_data.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('QuestsScreen shows title', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuestsScreen()));
    await tester.pump();
    expect(find.text('Quests'), findsOneWidget);
  });

  testWidgets('QuestsScreen shows first quest title in English', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuestsScreen()));
    await tester.pump();
    expect(find.text(questsData.first.titleEn), findsOneWidget);
  });
}