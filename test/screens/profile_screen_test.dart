import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/ui/screens/profile_screen.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('ProfileScreen shows title and stat cards', (tester) async {
    AppState.xp = 0;
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pump();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Level'), findsOneWidget);
    expect(find.text('Experience (XP)'), findsOneWidget);
    expect(find.text('Streak'), findsOneWidget);
    expect(find.text('Achievements'), findsOneWidget);
  });

  testWidgets('ProfileScreen shows XP value', (tester) async {
    AppState.xp = 250;
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pump();
    expect(find.textContaining('250'), findsWidgets);
  });
}