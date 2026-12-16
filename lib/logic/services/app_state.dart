import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ayas_languageland/models/achievement.dart';
import 'package:ayas_languageland/models/card_progress.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';
import 'dart:convert';

class AppState {
  AppState._();

  static const String _keyXp = 'xp';
  static const String _keyLevel = 'level';
  static const String _keyStreak = 'currentStreak';
  static const String _keyCards = 'cards';
  static const String _keyLearnedWords = 'learnedWords';
  static const String _keyAchievements = 'unlockedAchievements';
  static const String _keyClaimedQuests = 'claimedQuests';
  static const String _keyFirstLaunch = 'firstLaunchDone';

  static int xp = 0;
  static int level = 1;
  static int currentStreak = 0;
  static Map<String, CardProgress> cards = {};
  static Set<String> learnedWords = {};
  static Set<String> unlockedAchievements = {};
  static Set<String> claimedQuests = {};
  static int? pendingLevelUp;
  static Achievement? pendingAchievement;

  static bool isDarkMode = true;
  static String languageCode = 'ru';
  static bool isSoundEnabled = true;
  static bool isMusicEnabled = true;
  static bool isTTSEnabled = true;
  static String userName = '';
  static String userAvatar = '';

  static final ValueNotifier<bool> themeNotifier = ValueNotifier<bool>(true);

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      xp = prefs.getInt(_keyXp) ?? 0;
      level = prefs.getInt(_keyLevel) ?? 1;
      currentStreak = prefs.getInt(_keyStreak) ?? 0;

      final cardsJson = prefs.getString(_keyCards);
      if (cardsJson != null) {
        final Map<String, dynamic> decoded = jsonDecode(cardsJson);
        cards = decoded.map((k, v) => MapEntry(k, CardProgress.fromJson(v)));
      }

      final lw = prefs.getStringList(_keyLearnedWords);
      if (lw != null) learnedWords = lw.toSet();

      final ua = prefs.getStringList(_keyAchievements);
      if (ua != null) unlockedAchievements = ua.toSet();

      final cq = prefs.getStringList(_keyClaimedQuests);
      if (cq != null) claimedQuests = cq.toSet();

      isDarkMode = prefs.getBool('isDarkMode') ?? true;
      languageCode = prefs.getString('languageCode') ?? 'ru';
      isSoundEnabled = prefs.getBool('isSoundEnabled') ?? true;
      isMusicEnabled = prefs.getBool('isMusicEnabled') ?? true;
      isTTSEnabled = prefs.getBool('isTTSEnabled') ?? true;
      userName = prefs.getString('userName') ?? '';
      userAvatar = prefs.getString('userAvatar') ?? '';

      // Обновляем слушатели темы и языка
      themeNotifier.value = isDarkMode;
      AppLoc.lang.value = languageCode;

      print('AppState loaded: xp=$xp, level=$level, cards=${cards.length}');
    } catch (e) {
      print('AppState.load error: $e');
    }
  }

  static Future<void> save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_keyXp, xp);
      await prefs.setInt(_keyLevel, level);
      await prefs.setInt(_keyStreak, currentStreak);

      final cardsJson = jsonEncode(cards.map((k, v) => MapEntry(k, v.toJson())));
      await prefs.setString(_keyCards, cardsJson);

      await prefs.setStringList(_keyLearnedWords, learnedWords.toList());
      await prefs.setStringList(_keyAchievements, unlockedAchievements.toList());
      await prefs.setStringList(_keyClaimedQuests, claimedQuests.toList());

      await prefs.setBool('isDarkMode', isDarkMode);
      await prefs.setString('languageCode', languageCode);
      await prefs.setBool('isSoundEnabled', isSoundEnabled);
      await prefs.setBool('isMusicEnabled', isMusicEnabled);
      await prefs.setBool('isTTSEnabled', isTTSEnabled);
      await prefs.setString('userName', userName);
      await prefs.setString('userAvatar', userAvatar);

      print('AppState saved: xp=$xp, level=$level');
    } catch (e) {
      print('AppState.save error: $e');
    }
  }

  static Future<void> ensureFirstLaunchSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool(_keyFirstLaunch) ?? false;
    if (!done) {
      await save();
      await prefs.setBool(_keyFirstLaunch, true);
      print('First launch saved');
    }
  }

  static void addXP(int amount) {
    xp += amount;
    if (xp >= level * 100) {
      level++;
      pendingLevelUp = level;
    }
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
      addXP(10);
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
      return nextReviewDate.isBefore(today) ||
          nextReviewDate.isAtSameMomentAs(today);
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

  static void toggleTheme() {
    isDarkMode = !isDarkMode;
    themeNotifier.value = isDarkMode;
  }

  static void setLanguage(String code) {
    languageCode = code;
    AppLoc.lang.value = code; // <-- обязательно!
    save();
  }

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
    await save();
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