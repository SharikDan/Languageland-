import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

/// Сервис уведомлений для напоминаний стрика и ачивок
/// Notification service for streak reminders and achievements
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();
  static NotificationService get instance => _instance;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _available = false;

  static const AndroidNotificationDetails _channel = AndroidNotificationDetails(
    'languageland_reminders',
    'Напоминания Languageland',
    channelDescription: 'Ежедневные напоминания о занятиях и разблокированные ачивки',
    importance: Importance.high,
    priority: Priority.high,
  );

  static const NotificationDetails _details = NotificationDetails(
    android: _channel,
    iOS: DarwinNotificationDetails(),
  );

  /// Инициализация сервиса уведомлений (вызывается в main.dart)
  Future<void> init() async {
    // Web не поддерживает локальные уведомления — тихо пропускаем
    if (kIsWeb) return;
    try {
      tzdata.initializeTimeZones();
      try {
        final localTz = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(localTz));
      } catch (_) {
        // fallback: остаёмся на UTC
      }

      const initSettings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      );
      await _plugin.initialize(initSettings);

      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      final granted = await android?.requestNotificationsPermission() ?? true;
      _available = granted;
      debugPrint('✓ NotificationService инициализирован (available: $_available)');
    } catch (e) {
      debugPrint('✗ Ошибка инициализации NotificationService: $e');
    }
  }

  /// Уведомление о текущем стрике
  Future<void> showStreakReminder(int days) async {
    await show(
      title: '🔥 Стрик: $days дн.',
      body: days == 0
          ? 'Пора позаниматься японским и не потерять прогресс!'
          : 'Ты держишься уже $days дней! Продолжай в том же духе!',
    );
  }

  /// Уведомление о разблокировке ачивки
  Future<void> showAchievementUnlocked(String title) async {
    await show(title: '🏆 Новая ачивка!', body: title);
  }

  /// Обычное уведомление
  Future<void> show({required String title, required String body}) async {
    if (!_available) {
      debugPrint('📱 Уведомление (no-op): $title - $body');
      return;
    }
    try {
      await _plugin.show(DateTime.now().millisecondsSinceEpoch % 100000, title, body, _details);
    } catch (e) {
      debugPrint('✗ Ошибка при отправке notification: $e');
    }
  }

  /// Ежедневное напоминание на определённое время
  Future<void> scheduleDaily({required int hour, required int minute}) async {
    if (!_available) {
      debugPrint('📅 Напоминание запланировано (no-op) на $hour:${minute.toString().padLeft(2, '0')}');
      return;
    }
    try {
      await _plugin.cancel(9999);
      final now = tz.TZDateTime.now(tz.local);
      var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
      if (!scheduled.isAfter(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }
      await _plugin.periodicallyShow(
        9999,
        '⏰ Время занятий!',
        'Ая ждёт тебя в Languageland. 10 знаков в день — и ты заговорёшь!',
        RepeatInterval.daily,
        _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      debugPrint('📅 Ежедневное напоминание запланировано (первый показ: $scheduled)');
    } catch (e) {
      debugPrint('✗ Ошибка при планировании daily reminder: $e');
    }
  }
}
