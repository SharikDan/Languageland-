import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/logic/services/ai_service.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';

void main() {
  group('AyaAi (локальный ИИ-ответчик)', () {
    setUp(() => AppLoc.lang.value = 'ru');

    test('распознаёт приветствие', () {
      final r = AyaAi.getResponse('Привет!');
      expect(r, isNotEmpty);
      expect(r.toLowerCase(), anyOf(contains('привет'), contains('охаё'), contains('рада')));
    });

    test('отвечает на "кто ты"', () {
      expect(AyaAi.getResponse('кто ты?'), contains('Ая'));
    });

    test('подсказка по знаку каны', () {
      final r = AyaAi.getResponse('расскажи про あ');
      expect(r, contains('あ'));
    });

    test('английский режим', () {
      AppLoc.lang.value = 'en';
      expect(AyaAi.getResponse('hello').toLowerCase(), contains('aya'));
    });

    test('ответы не содержат mojibake', () {
      for (final q in ['привет', 'да', 'нет', 'как дела', 'аниме', 'помоги', 'пока', 'молодец', 'кто ты', 'qwerty']) {
        final r = AyaAi.getResponse(q);
        expect(r.contains('Ã'), isFalse, reason: 'mojibake в ответе на "$q": $r');
      }
    });
  });
}
