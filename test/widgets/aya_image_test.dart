import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/widgets/aya_image.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('AyaImage shows fallback emoji when asset missing', (tester) async {
    await tester.pumpWidget(wrapWithApp(const AyaImage(emotion: 'joy', size: 200)));
    await tester.pump();
    expect(find.text('🎌'), findsOneWidget);
  });

  testWidgets('AyaImage widget builds without exceptions', (tester) async {
    await tester.pumpWidget(wrapWithApp(const AyaImage(emotion: 'neutral', size: 100)));
    await tester.pump();
    expect(find.byType(AyaImage), findsOneWidget);
  });
}