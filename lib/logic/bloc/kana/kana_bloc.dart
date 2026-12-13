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
    // Логика инициализации
  }

  Future<void> _onCheck(
    KanaCheckEvent event,
    Emitter<KanaState> emit,
  ) async {
    try {
      final bool isCorrect = event.isCorrect;

      // Виброотклик
      if (isCorrect) {
        HapticFeedback.lightImpact();
      } else {
        HapticFeedback.heavyImpact();
      }

      // Записываем ответ через SRS
      final cId = 'kana_current'; // Замени на реальный cardId из стейта
      AppState.recordAnswer(cId, isCorrect);

      // Записываем через репозиторий (для DI)
      await _progressRepository.recordAnswer(isCorrect);
      if (isCorrect) {
        await _progressRepository.addXP(10);
      }
      await _progressRepository.saveProgress();

      // emit(KanaSuccess(isCorrect: isCorrect)); // раскомментируй при необходимости
    } catch (e) {
      print('Error in KanaBloc: $e');
    }
  }
}