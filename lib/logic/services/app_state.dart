import 'package:flutter/material.dart';
import 'package:ayas_languageland/models/achievement.dart';
import 'package:ayas_languageland/models/card_progress.dart';
import 'package:ayas_languageland/logic/repositories/settings_repository.dart';
import 'package:ayas_languageland/logic/repositories/profile_repository.dart';

class AppState {
  AppState._();

  static SettingsRepository get _settings => SettingsRepository.instance;
  static ProfileRepository get _profile => ProfileRepository.instance;

  // === Прогресс (простые статические переменные) ===
  static int xp = 0;
  static int level = 1;
  static int currentStreak = 0;
  static Map<String, CardProgress> cards = {};
  static Set<String> learnedWords = {};
  static Set<String> unlockedAchievements = {};
  static int? pendingLevelUp;
  static Achievement? pendingAchievement;
  static Set<String> claimedQuests = {};

  // === Настройки ===
  static bool get isDarkMode => _settings.isDarkMode;
  static set isDarkMode(bool v) => _settings.isDarkMode = v;

  static String get languageCode => _settings.languageCode;
  static set languageCode(String v) => _settings.languageCode = v;

  static bool get isSoundEnabled => _settings.isSoundEnabled;
  static set isSoundEnabled(bool v) => _settings.isSoundEnabled = v;

  static bool get isMusicEnabled => _settings.isMusicEnabled;
  static set isMusicEnabled(bool v) => _settings.isMusicEnabled = v;

  static bool get isTTSEnabled => _settings.isTTSEnabled;
  static set isTTSEnabled(bool v) => _settings.isTTSEnabled = v;

  // === Профиль ===
  static String get userName => _profile.userName;
  static set userName(String v) => _profile.userName = v;

  static String get userAvatar => _profile.userAvatar;
  static set userAvatar(String v) => _profile.userAvatar = v;

  static ValueNotifier<bool> get themeNotifier => _settings.themeNotifier;

  // === Методы ===
  static Future<void> load() async {
    try {
      // Защита от зависания: если репозитории сломаны, мы просто идём дальше с дефолтными значениями
      await Future.wait([_settings.load(), _profile.load()]);
    } catch (e) {
      print('⚠️ AppState.load() warning (using defaults): $e');
    }
  }

  static Future<void> save() async {
    try {
      await Future.wait([_settings.save(), _profile.save()]);
    } catch (e) {
      print('⚠️ AppState.save() warning: $e');
    }
  }

  static void addXP(int amount) {
    xp += amount;
  }

  static void updateStreak() {
    currentStreak++;
  }

  static String cardId(String type, String char) => '$type-$char';

  static void recordAnswer(String cId, bool correct) {
    final card = cards.putIfAbsent(cId, () => CardProgress(cardId: cId));
    final now = DateTime.now();

    if (correct) {
      card.easeFactor = (card.easeFactor + 0.1).clamp(1.3, 2.5);
      if (card.interval == 0) {
        card.interval = 1;
      } else if (card.interval == 1) {
        card.interval = 3;
      } else {
        card.interval = (card.interval * card.easeFactor).round();
      }
      card.repetitions++;
    } else {
      card.easeFactor = (card.easeFactor - 0.2).clamp(1.3, 2.5);
      card.interval = 1;
      card.repetitions = 0;
    }

    card.lastReview = now;
    card.nextReview = now.add(Duration(days: card.interval));
  }

  static List<CardProgress> getCardsForToday() {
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
      ..sort((a, b) => a.nextReview.compareTo(b.nextReview));
  }

  static int getCardMastery(String cId) {
    final card = cards[cId];
    if (card == null) return 0;
    if (card.repetitions == 0) return 0;

    final baseMastery = (card.repetitions * 10).clamp(0, 70);
    final easeBonus = ((card.easeFactor - 1.3) * 30).clamp(0, 30);
    final daysOverdue = DateTime.now().difference(card.nextReview).inDays;
    final overduePenalty = (daysOverdue * 5).clamp(0, 20);

    return (baseMastery + easeBonus - overduePenalty).clamp(0, 100).toInt();
  }

  static void toggleTheme() => _settings.toggleTheme();
  static void setLanguage(String code) => _settings.setLanguage(code);

  static Future<void> resetProgress() async {
    xp = 0;
    level = 1;
    currentStreak = 0;
    cards = {};
    learnedWords = {};
    unlockedAchievements = {};
    claimedQuests = {};
    pendingLevelUp = null;
    pendingAchievement = null;
  }

  static void claimQuest(String questId, int reward) {
    claimedQuests.add(questId);
    addXP(reward);
  }

  static bool checkDailyReward() => true;

  static void cheatProgress() {
    xp += 1000;
  }
}