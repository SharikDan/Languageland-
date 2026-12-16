import 'package:flutter/material.dart';

class AppLoc {
  // Текущий язык: 'ru' или 'en'
  static final ValueNotifier<String> lang = ValueNotifier('en');

  static bool get isEn => lang.value == 'en';

  // ───────── UI / MENU / SCREENS ─────────
  static const Map<String, String> _ru = {
    'map': 'Карта', 'kana': 'Кана', 'kanji': 'Кандзи', 'vocab': 'Слова',
    'grammar': 'Грамм.', 'srs': 'SRS', 'quests': 'Квесты',
    'chat': 'Чат с Аей', 'profile': 'Профиль', 'settings': 'Настр.',
    'cancel': 'Отмена', 'save': 'Сохранить', 'level': 'Уровень',
    'days': 'дн.', 'update': 'Обновить', 'meaning': 'Значение',
    'explanation': 'Объяснение', 'examples': 'Примеры', 'claim': 'Получить',
    'aya_hints': 'Ая подсказывает', 'got_it': 'Понятно', 'ok': 'ОК',
    'close': 'Закрыть', 'retry': 'Ещё раз',
    'settings_title': 'Настройки', 'appearance': 'Внешний вид',
    'dark_theme': 'Тёмная тема', 'dark_theme_sub': 'Включить ночной режим',
    'language': 'Язык интерфейса', 'russian': 'Русский', 'english': 'English',
    'data': 'Данные', 'reset': 'Сбросить прогресс',
    'reset_sub': 'Удалить весь прогресс',
    'reset_confirm_title': 'Сбросить прогресс?',
    'reset_confirm_body': 'Весь прогресс будет удалён.',
    'sound_tts': 'Звук и озвучка', 'sound_fx': 'Звуковые эффекты',
    'sound_fx_sub': 'Клики, ответы', 'bg_music': 'Фоновая музыка',
    'bg_music_sub': 'Музыка', 'tts_voice': 'Озвучка (TTS)',
    'tts_voice_sub': 'Японское произношение',
    'map_title': 'Карта путешествия', 'map_sub': 'Пройдите все земли',
    'hiragana': 'Хирагана', 'hiragana_sub': 'Стартовая деревня',
    'katakana': 'Катакана', 'katakana_sub': 'Восточный квартал',
    'vocab_title': 'Слова', 'vocab_sub': 'Лавка торговца',
    'grammar_title': 'Грамматика', 'grammar_sub': 'Храм мудрости',
    'srs_title': 'SRS', 'srs_sub': 'Башня памяти',
    'master': 'Мастер', 'master_sub': 'Замок сёгуна',
    'vocab_title_screen': 'Словарь', 'vocab_sub_screen': 'Изучайте слова',
    'search_hint': 'Поиск...', 'not_found': 'Не найдено',
    'profile_title': 'Профиль', 'student': 'Ученик',
    'student_sub': 'Твой путь начинается!', 'xp': 'Опыт (XP)',
    'streak': 'Стрик', 'next_level': 'До след. уровня',
    'achievements': 'Достижения', 'edit_profile': 'Редактировать',
    'name': 'Имя', 'quests_title': 'Квесты',
    'quests_sub': 'Выполняйте задания',
    'srs_main_title': 'Повторение (SRS)',
    'srs_main_sub': 'Интервальное повторение',
    'srs_done': 'На сегодня всё!', 'srs_done_sub': 'Вы повторили всё.',
    'left': 'Осталось', 'box': 'Коробка', 'show_answer': 'Показать',
    'dont_remember': 'Не помню', 'remember': 'Помню',
    'kana_question': 'Вопрос', 'kana_of': 'из', 'kana_correct': 'Правильно',
    'kana_wrong': 'Ошибок', 'kana_check': 'Проверить', 'kana_next': 'Дальше',
    'kana_finished': 'Урок завершен!', 'kana_accuracy': 'Точность',
    'kana_retry': 'Ещё раз', 'kana_char': 'Символ',
    'kana_your_answer': 'Твой ответ', 'kana_correct_answer': 'Верно',
    'kanji_title': 'Кандзи N5', 'kanji_sub': '100 базовых иероглифов',
    'onyomi': 'Онное', 'kunyomi': 'Кунное',
    'chat_title': 'Ая (ИИ)', 'chat_online': 'Онлайн',
    'chat_loading': 'Загрузка...', 'chat_type_message': 'Напиши сообщение...',
    'chat_thinking': 'Ая думает...',
  };

  static const Map<String, String> _en = {
    'map': 'Map', 'kana': 'Kana', 'kanji': 'Kanji', 'vocab': 'Vocab',
    'grammar': 'Grammar', 'srs': 'SRS', 'quests': 'Quests',
    'chat': 'Chat', 'profile': 'Profile', 'settings': 'Settings',
    'cancel': 'Cancel', 'save': 'Save', 'level': 'Level',
    'days': 'days', 'update': 'Refresh', 'meaning': 'Meaning',
    'explanation': 'Explanation', 'examples': 'Examples', 'claim': 'Claim',
    'aya_hints': 'Aya suggests', 'got_it': 'Got it', 'ok': 'OK',
    'close': 'Close', 'retry': 'Try again',
    'settings_title': 'Settings', 'appearance': 'Appearance',
    'dark_theme': 'Dark Theme', 'dark_theme_sub': 'Enable night mode',
    'language': 'Language', 'russian': 'Russian', 'english': 'English',
    'data': 'Data', 'reset': 'Reset Progress',
    'reset_sub': 'Delete all progress',
    'reset_confirm_title': 'Reset progress?',
    'reset_confirm_body': 'All progress will be deleted.',
    'sound_tts': 'Sound & TTS', 'sound_fx': 'Sound Effects',
    'sound_fx_sub': 'Clicks, answers', 'bg_music': 'Background Music',
    'bg_music_sub': 'Music', 'tts_voice': 'TTS Voice',
    'tts_voice_sub': 'Japanese pronunciation',
    'map_title': 'Journey Map', 'map_sub': 'Conquer all lands',
    'hiragana': 'Hiragana', 'hiragana_sub': 'Starting Village',
    'katakana': 'Katakana', 'katakana_sub': 'Eastern Quarter',
    'vocab_title': 'Vocab', 'vocab_sub': "Merchant's Shop",
    'grammar_title': 'Grammar', 'grammar_sub': 'Temple of Wisdom',
    'srs_title': 'SRS', 'srs_sub': 'Tower of Memory',
    'master': 'Master', 'master_sub': "Shogun's Castle",
    'vocab_title_screen': 'Vocabulary', 'vocab_sub_screen': 'Learn words',
    'search_hint': 'Search...', 'not_found': 'Not found',
    'profile_title': 'Profile', 'student': 'Student',
    'student_sub': 'Your journey begins!', 'xp': 'Experience (XP)',
    'streak': 'Streak', 'next_level': 'To next level',
    'achievements': 'Achievements', 'edit_profile': 'Edit Profile',
    'name': 'Name', 'quests_title': 'Quests',
    'quests_sub': 'Complete tasks',
    'srs_main_title': 'Review (SRS)',
    'srs_main_sub': 'Spaced repetition',
    'srs_done': 'All done for today!', 'srs_done_sub': 'You reviewed all.',
    'left': 'Left', 'box': 'Box', 'show_answer': 'Show answer',
    'dont_remember': "Don't remember", 'remember': 'Remember',
    'kana_question': 'Question', 'kana_of': 'of', 'kana_correct': 'Correct',
    'kana_wrong': 'Mistakes', 'kana_check': 'Check', 'kana_next': 'Next',
    'kana_finished': 'Lesson completed!', 'kana_accuracy': 'Accuracy',
    'kana_retry': 'Try again', 'kana_char': 'Character',
    'kana_your_answer': 'Your answer', 'kana_correct_answer': 'Correct',
    'kanji_title': 'Kanji N5', 'kanji_sub': '100 basic characters',
    'onyomi': 'Onyomi', 'kunyomi': 'Kunyomi',
    'chat_title': 'Aya (AI)', 'chat_online': 'Online',
    'chat_loading': 'Loading...', 'chat_type_message': 'Type a message...',
    'chat_thinking': 'Aya is thinking...',
  };

  // ───────── ДАННЫЕ (КВЕСТЫ / АЧИВКИ) ─────────
  static const Map<String, String> _questTitleRu = {
    'complete_hiragana': 'Освоить хирагану',
    'complete_katakana': 'Освоить катакану',
    'learn_10_kanji': 'Первые кандзи',
    'learn_50_kanji': 'Половина кандзи N5',
    'learn_20_words': 'Базовый словарь',
    'daily_practice_7': 'Неделя практики',
  };
  static const Map<String, String> _questTitleEn = {
    'complete_hiragana': 'Master Hiragana',
    'complete_katakana': 'Master Katakana',
    'learn_10_kanji': 'First Kanji',
    'learn_50_kanji': 'Half of N5 Kanji',
    'learn_20_words': 'Basic Vocabulary',
    'daily_practice_7': 'Week of Practice',
  };
  static const Map<String, String> _questDescRu = {
    'complete_hiragana': 'Выучите все 46 знаков хираганы',
    'complete_katakana': 'Выучите все 46 знаков катаканы',
    'learn_10_kanji': 'Выучите 10 кандзи',
    'learn_50_kanji': 'Выучите 50 кандзи',
    'learn_20_words': 'Выучите 20 слов',
    'daily_practice_7': 'Занимайтесь 7 дней подряд',
  };
  static const Map<String, String> _questDescEn = {
    'complete_hiragana': 'Learn all 46 Hiragana characters',
    'complete_katakana': 'Learn all 46 Katakana characters',
    'learn_10_kanji': 'Learn 10 Kanji',
    'learn_50_kanji': 'Learn 50 Kanji',
    'learn_20_words': 'Learn 20 words',
    'daily_practice_7': 'Study 7 days in a row',
  };

  static const Map<String, String> _achTitleRu = {
    'first_lesson': 'Первые шаги (и первые ошибки)',
    'hiragana_master': 'Сигма Хираганы',
    'katakana_master': 'Катакана? Не, не слышал',
    'kanji_beginner': 'Начинающий кандзист',
    'kanji_master': 'Повелитель кандзи N5',
    'vocab_10': 'Анимешник',
    'vocab_50': 'Словарный запас Скибиди',
    'vocab_80': 'Полиглот (почти)',
    'grammar_5': 'Грамматический Терминатор',
    'grammar_all': 'Знаток грамматики',
    'streak_3': 'Стрик-машина',
    'streak_7': 'Неделя без читерства',
    'streak_30': 'Монах дзен',
    'level_5': 'Пятый уровень',
    'level_10': 'Сенсей',
    'perfect_lesson': 'Идеально (как у Шрека)',
    'review_master': 'Мастер повторений',
    'early_bird': 'Ранняя птичка',
    'night_owl': 'Сова (Ночной дожор)',
    'speed_demon': 'Скорость света',
  };
  static const Map<String, String> _achTitleEn = {
    'first_lesson': 'First Steps (and First Mistakes)',
    'hiragana_master': 'Hiragana Sigma',
    'katakana_master': 'Katakana? Never heard of it',
    'kanji_beginner': 'Beginner Kanji Master',
    'kanji_master': 'Lord of Kanji N5',
    'vocab_10': 'Anime Fan',
    'vocab_50': 'Skibidi Vocabulary',
    'vocab_80': 'Polyglot (almost)',
    'grammar_5': 'Grammar Terminator',
    'grammar_all': 'Grammar Expert',
    'streak_3': 'Streak Machine',
    'streak_7': 'A Week Without Cheating',
    'streak_30': 'Zen Monk',
    'level_5': 'Level Five',
    'level_10': 'Sensei',
    'perfect_lesson': 'Perfect (Like Shrek)',
    'review_master': 'Master of Repetitions',
    'early_bird': 'Early Bird',
    'night_owl': 'Night Owl',
    'speed_demon': 'Speed of Light',
  };
  static const Map<String, String> _achDescRu = {
    'first_lesson': 'Завершите самый первый урок в своей жизни',
    'hiragana_master': 'Выучите все 46 знаков. Теперь вы не в стае, вы — сигма!',
    'katakana_master': 'Выучите все 46 знаков катаканы',
    'kanji_beginner': 'Выучите первые 10 иероглифов (это только начало)',
    'kanji_master': 'Выучите все 100 кандзи N5. Уважение!',
    'vocab_10': 'Выучите 10 слов. Теперь можете смотреть аниме без сабов (нет)',
    'vocab_50': 'Выучите 50 слов. Скибиди доп доп ес ес!',
    'vocab_80': 'Выучите все 80 слов. Япония гордится тобой.',
    'grammar_5': 'Изучите 5 конструкций. Hasta la vista, ошибки!',
    'grammar_all': 'Изучите все 15 конструкций. Вы говорите лучше носителя!',
    'streak_3': 'Занимайтесь 3 дня подряд',
    'streak_7': 'Занимайтесь 7 дней подряд. Впечатляет!',
    'streak_30': 'Занимайтесь 30 дней подряд. Даже Будда в шоке.',
    'level_5': 'Достигните 5 уровня. Начало пути.',
    'level_10': 'Достигните 10 уровня. Теперь вы можете учить других.',
    'perfect_lesson': 'Пройдите урок без единой ошибки. Somebody once told me...',
    'review_master': 'Завершите 50 SRS-повторений. Память как у слона.',
    'early_bird': 'Занимайтесь до 7 утра. Ты вообще спал?',
    'night_owl': 'Занимайтесь после 23:00. Иди спать, завтра рано вставать!',
    'speed_demon': 'Ответьте на 20 вопросов за 1 минуту. Ты читер?',
  };
  static const Map<String, String> _achDescEn = {
    'first_lesson': 'Complete the very first lesson of your life',
    'hiragana_master': 'Learn all 46 characters. You are not in the pack, you are sigma!',
    'katakana_master': 'Learn all 46 katakana characters',
    'kanji_beginner': 'Learn the first 10 kanji (this is just the beginning)',
    'kanji_master': 'Learn all 100 N5 kanji. Respect!',
    'vocab_10': 'Learn 10 words. Now you can watch anime without subs (no)',
    'vocab_50': 'Learn 50 words. Skibidi dop dop yes yes!',
    'vocab_80': 'Learn all 80 words. Japan is proud of you.',
    'grammar_5': 'Learn 5 constructions. Hasta la vista, mistakes!',
    'grammar_all': 'Learn all 15 constructions. You speak better than a native!',
    'streak_3': 'Study 3 days in a row',
    'streak_7': 'Study 7 days in a row. Impressive!',
    'streak_30': 'Study 30 days in a row. Even Buddha is shocked.',
    'level_5': 'Reach level 5. The beginning of the journey.',
    'level_10': 'Reach level 10. Now you can teach others.',
    'perfect_lesson': 'Complete a lesson without a single mistake. Somebody once told me...',
    'review_master': 'Complete 50 SRS reviews. Memory like an elephant.',
    'early_bird': 'Study before 7 AM. Did you even sleep?',
    'night_owl': 'Study after 11 PM. Go to sleep, early rise tomorrow!',
    'speed_demon': 'Answer 20 questions in 1 minute. Are you cheating?',
  };

  // ───────── МЕТОДЫ ─────────
  static String t(String key) {
    final map = isEn ? _en : _ru;
    return map[key] ?? key;
  }

  static String questTitle(String id, String fallback) {
    final map = isEn ? _questTitleEn : _questTitleRu;
    return map[id] ?? fallback;
  }

  static String questDesc(String id, String fallback) {
    final map = isEn ? _questDescEn : _questDescRu;
    return map[id] ?? fallback;
  }

  static String achTitle(String id, String fallback) {
    final map = isEn ? _achTitleEn : _achTitleRu;
    return map[id] ?? fallback;
  }

  static String achDesc(String id, String fallback) {
    final map = isEn ? _achDescEn : _achDescRu;
    return map[id] ?? fallback;
  }
}