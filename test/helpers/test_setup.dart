import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';

/// Настраивает тестовое окружение
Future<void> setUpTestEnvironment({String lang = 'en'}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  AppLoc.lang.value = lang;

  // Сброс статических полей AppState
  AppState.xp = 0;
  AppState.currentStreak = 0;
  AppState.cards.clear();
  AppState.learnedWords.clear();
  AppState.unlockedAchievements.clear();
  AppState.pendingLevelUp = null;
  AppState.pendingAchievement = null;
  AppState.isDarkMode = false;
  AppState.themeNotifier.value = false;
}

/// Оборачивает виджет в MaterialApp + Scaffold
Widget wrapWithApp(Widget child) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(body: child),
  );
}