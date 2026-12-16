import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/widgets/achievement_dialog.dart';
import 'package:ayas_languageland/models/achievement.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('AchievementDialog displays title and description', (tester) async {
    final achievement = Achievement(
      id: 'test_1',
      title: 'Test Achievement',
      titleEn: 'Test Achievement EN',
      description: 'Test Description',
      descriptionEn: 'Test Description EN',
      iconName: 'star',
    );

    await tester.pumpWidget(wrapWithApp(AchievementDialog(achievement: achievement)));
    await tester.pump();

    expect(find.text('🏆 Achievement!'), findsOneWidget);
    expect(find.text('Test Achievement'), findsOneWidget);
    expect(find.text('Test Description'), findsOneWidget);
    expect(find.text('Great!'), findsOneWidget);
  });
}