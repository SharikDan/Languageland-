import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/data/hiragana_data.dart';
import 'package:ayas_languageland/data/katakana_data.dart';

void main() {
  group('Kana data integrity', () {
    test('хирагана содержит 46 основных знаков без дубликатов', () {
      expect(hiraganaData.length, 46);
      final chars = hiraganaData.map((k) => k.char).toSet();
      expect(chars.length, hiraganaData.length);
    });

    test('катакана не пуста и без дубликатов', () {
      expect(katakanaData, isNotEmpty);
      final chars = katakanaData.map((k) => k.char).toSet();
      expect(chars.length, katakanaData.length);
    });

    test('у каждого знака непустой romaji', () {
      for (final k in [...hiraganaData, ...katakanaData]) {
        expect(k.romaji.trim(), isNotEmpty, reason: 'romaji пуст для ${k.char}');
      }
    });
  });
}
