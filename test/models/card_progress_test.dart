import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/models/card_progress.dart';

void main() {
  group('CardProgress (SRS)', () {
    test('начальное состояние', () {
      final c = CardProgress(cardId: 'kana_あ');
      expect(c.box, 1);
      expect(c.nextReviewMs, 0);
      expect(c.correctStreak, 0);
      expect(c.lapses, 0);
    });

    test('правильный ответ повышает коробку до 5 и не выше', () {
      final c = CardProgress(cardId: 'x');
      for (int i = 0; i < 10; i++) {
        c.recordCorrect();
      }
      expect(c.box, 5);
      expect(c.correctStreak, 10);
      expect(c.nextReviewMs, greaterThan(0));
    });

    test('неправильный ответ сбрасывает в первую коробку и увеличивает lapses', () {
      final c = CardProgress(cardId: 'x')
        ..recordCorrect()
        ..recordCorrect();
      expect(c.box, 3);
      c.recordIncorrect();
      expect(c.box, 1);
      expect(c.lapses, 1);
      expect(c.correctStreak, 0);
    });

    test('сериализация json round-trip', () {
      final c = CardProgress(
        cardId: 'vocab_ねこ',
        box: 4,
        nextReviewMs: 1234567890,
        lapses: 2,
        correctStreak: 6,
      );
      final restored = CardProgress.fromJson(c.toJson());
      expect(restored.cardId, c.cardId);
      expect(restored.box, c.box);
      expect(restored.nextReviewMs, c.nextReviewMs);
      expect(restored.lapses, c.lapses);
      expect(restored.correctStreak, c.correctStreak);
    });
  });
}
