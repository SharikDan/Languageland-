import 'package:ayas_languageland/models/card_progress.dart';

/// Умный алгоритм интервального повторения (SRS)
/// Основан на методе SuperMemo-2 (как в Anki), но адаптирован для игры
class SrsAlgorithm {
  /// Рассчитывает следующую дату повторения карточки
  static DateTime calculateNextReview(CardProgress card, bool isCorrect) {
    final now = DateTime.now();
    
    if (isCorrect) {
      // Если ответ правильный, увеличиваем интервал
      card.easeFactor = (card.easeFactor + 0.1).clamp(1.3, 2.5);
      card.interval = _getNextInterval(card.interval, card.easeFactor);
      card.repetitions++;
    } else {
      // Если ответ неправильный, сбрасываем прогресс
      card.easeFactor = (card.easeFactor - 0.2).clamp(1.3, 2.5);
      card.interval = 1; // Повторить через 1 день
      card.repetitions = 0;
    }
    
    card.lastReview = now;
    card.nextReview = now.add(Duration(days: card.interval));
    
    return card.nextReview;
  }
  
  /// Рассчитывает следующий интервал в днях
  static int _getNextInterval(int currentInterval, double easeFactor) {
    if (currentInterval == 0) return 1; // Первый раз: повторить завтра
    if (currentInterval == 1) return 3; // Второй раз: через 3 дня
    
    // Формула SuperMemo-2
    return (currentInterval * easeFactor).round();
  }
  
  /// Возвращает список карточек, которые нужно повторить сегодня
  static List<CardProgress> getCardsForReview(Map<String, CardProgress> cards) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    return cards.values.where((card) {
      final nextReviewDate = DateTime(
        card.nextReview.year,
        card.nextReview.month,
        card.nextReview.day,
      );
      return nextReviewDate.isBefore(today) || nextReviewDate.isAtSameMomentAs(today);
    }).toList()
      ..sort((a, b) => a.nextReview.compareTo(b.nextReview)); // Сортируем по дате
  }
  
  /// Рассчитывает "здоровье" карточки (0-100%)
  /// Показывает, насколько хорошо пользователь знает эту карточку
  static int calculateMastery(CardProgress card) {
    if (card.repetitions == 0) return 0;
    
    // Базовый процент от количества повторений
    final baseMastery = (card.repetitions * 10).clamp(0, 70);
    
    // Бонус за высокий ease factor
    final easeBonus = ((card.easeFactor - 1.3) * 30).clamp(0, 30);
    
    // Штраф за пропущенные повторения
    final daysOverdue = DateTime.now().difference(card.nextReview).inDays;
    final overduePenalty = (daysOverdue * 5).clamp(0, 20);
    
    return (baseMastery + easeBonus - overduePenalty).clamp(0, 100).toInt();
  }
}