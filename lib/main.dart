import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';
import 'package:ayas_languageland/logic/services/audio_service.dart';
import 'package:ayas_languageland/logic/services/tts_service.dart';
import 'package:ayas_languageland/logic/services/notification_service.dart';
import 'package:ayas_languageland/theme/app_theme.dart';
import 'package:ayas_languageland/ui/screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Инициализируем сервисы с таймаутами, чтобы ни один не смог заблокировать запуск
  await _safeInit(() => AppState.load(), 'AppState');
  await _safeInit(() => AudioService.init(), 'AudioService');
  await _safeInit(() => TtsService.instance.init(), 'TtsService');
  await _safeInit(() => NotificationService.instance.init(), 'NotificationService');

  runApp(const MyApp());
}

/// Безопасная инициализация с таймаутом (5 секунд)
Future<void> _safeInit(Future<void> Function() init, String name) async {
  try {
    await init().timeout(const Duration(seconds: 5));
    debugPrint('✓ $name инициализирован');
  } catch (e) {
    debugPrint('⚠️ Ошибка инициализации $name: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppState.themeNotifier,
      builder: (context, isDark, child) {
        return ValueListenableBuilder<String>(
          valueListenable: AppLoc.lang,
          builder: (context, langCode, child) {
            return MaterialApp(
              title: "Aya's Languageland",
              debugShowCheckedModeBanner: false,
              theme: isDark ? AppTheme.dark : AppTheme.light,
              home: const WelcomeScreen(),
            );
          },
        );
      },
    );
  }
}