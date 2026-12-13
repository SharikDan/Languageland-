import 'package:flutter/material.dart';
import 'package:ayas_languageland/models/achievement.dart';
import 'package:ayas_languageland/models/card_progress.dart';
import 'package:ayas_languageland/logic/repositories/settings_repository.dart';
import 'package:ayas_languageland/logic/repositories/profile_repository.dart';

class AppState {
  AppState._();

  static SettingsRepository get _settings => SettingsRepository.instance;
  static ProfileRepository get _profile => ProfileRepository.instance;

  // === Прогресс (простые статические переменные, без делегирования в сломанный репозиторий) ===
  static int xp = 0;
  static int level = 1;
  static int currentStreak = 0;
  static Map<String, CardProgress> cards = {};
  static Set<String> learnedWords = {};
  static Set<String> unlockedAchievements = {};
  static int? pendingLevelUp;
  static Achievement? pendingAchievement;
  static Set<String> claimedQuests = {};

  // === Настройки (делегируем в SettingsRepository) ===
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

  // === Профиль (делегируем в ProfileRepository) ===
  static String get userName => _profile.userName;
  static set userName(String v) => _profile.userName = v;

  static String get userAvatar => _profile.userAvatar;
  static set userAvatar(String v) => _profile.userAvatar = v;

  static ValueNotifier<bool> get themeNotifier => _settings.themeNotifier;

  // === Методы ===
  static Future<void> load() async {
    await Future.wait([
      _settings.load(),
      _profile.load(),
    ]);
  }

  static Future<void> save() async {
    await Future.wait([
      _settings.save(),
      _profile.save(),
    ]);
  }

  static void addXP(int amount) {
    xp += amount;
  }

  static void updateStreak() {
    currentStreak++;
  }

  static String cardId(String type, String char) => '$type-$char';

  static void recordAnswer(String cId, bool correct) {
    // Здесь будет логика SRS (интервального повторения)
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

  static bool checkDailyReward() => true; // Заглушка
  
  static void cheatProgress() {
    xp += 1000;
  }
}