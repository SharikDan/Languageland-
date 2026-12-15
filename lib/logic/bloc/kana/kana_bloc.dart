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

  Future<void> _onInit(KanaInitEvent event, Emitter<KanaState> emit) async {
    // При первом входе гарантированно сохраняем начальное состояние
    await AppState.ensureFirstLaunchSaved();
    await AppState.load();
  }

  Future<void> _onCheck(KanaCheckEvent event, Emitter<KanaState> emit) async {
    try {
      final bool isCorrect = event.isCorrect;

      if (isCorrect) {
        HapticFeedback.lightImpact();
      } else {
        HapticFeedback.heavyImpact();
      }

      AppState.recordAnswer('kana_current_card', isCorrect);
      
      // 🔥 ГЛАВНОЕ: Сохраняем прогресс ПОСЛЕ КАЖДОГО ответа
      await AppState.save();

      await _progressRepository.recordAnswer(isCorrect);
      if (isCorrect) {
        await _progressRepository.addXP(10);
      }
      await _progressRepository.saveProgress();

      print('✅ Answer processed. XP=${AppState.xp}, Level=${AppState.level}');
    } catch (e) {
      print('❌ KanaBloc error: $e');
    }
  }
}
