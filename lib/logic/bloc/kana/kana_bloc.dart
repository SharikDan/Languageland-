import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import '../../repositories/progress_repository.dart';
import 'kana_event.dart';
import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) {
    on<KanaInitEvent>(_onInit);
    on<KanaCheckEvent>(_onCheck);
  }

  void _onInit(KanaInitEvent event, Emitter<KanaState> emit) {
    // Здесь должна быть логика загрузки уровня. 
    // Если её нет, убедись, что твой UI не показывает бесконечный спиннер для состояния KanaInitial!
    print('KanaBloc: Инициализация режима ${event.mode}');
    // emit(KanaLoaded(...)); // Раскомментируй и подставь своё состояние загрузки, если оно есть
  }

  Future<void> _onCheck(KanaCheckEvent event, Emitter<KanaState> emit) async {
    try {
      final bool isCorrect = event.isCorrect;

      // 1. Виброотклик
      if (isCorrect) {
        HapticFeedback.lightImpact();
      } else {
        HapticFeedback.heavyImpact();
      }

      // 2. Запись в SRS (AppState)
      AppState.recordAnswer('kana_current_card', isCorrect);

      // 3. Запись через репозиторий (DI)
      await _progressRepository.recordAnswer(isCorrect);
      
      if (isCorrect) {
        await _progressRepository.addXP(10);
      }
      await _progressRepository.saveProgress();

      print('✅ KanaBloc: Ответ обработан успешно. isCorrect=$isCorrect');
      
      // ВАЖНО: Если у тебя есть состояние успеха, раскомментируй строку ниже!
      // Иначе UI никогда не узнает, что проверка завершена, и будет крутить спиннер.
      // emit(KanaSuccess(isCorrect: isCorrect)); 

    } catch (e, stackTrace) {
      print('❌ ОШИБКА В KanaBloc: $e');
      print(stackTrace);
      // ВАЖНО: Эмитим состояние ошибки, чтобы UI перестал грузиться и показал сообщение!
      // emit(KanaError(message: 'Произошла ошибка: $e'));
    }
  }
}