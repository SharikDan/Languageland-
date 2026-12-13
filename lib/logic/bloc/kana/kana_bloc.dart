import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/progress_repository.dart';
import 'kana_event.dart';
import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) { // Убедись, что KanaInitial() существует в kana_state.dart
    on<KanaInitEvent>(_onInit);
    on<KanaCheckEvent>(_onCheck);
  }

  void _onInit(KanaInitEvent event, Emitter<KanaState> emit) {
    // Твоя логика инициализации (например, загрузка первой карточки)
  }

  Future<void> _onCheck(KanaCheckEvent event, Emitter<KanaState> emit) async {
    try {
      // ⚠️ ВАЖНО: Замени эту строку на реальную проверку из твоего стейта!
      // Например: bool isCorrect = state.selectedRomaji == state.currentCard.romaji;
      bool isCorrect = true; 

      await _progressRepository.recordAnswer(isCorrect);
      
      if (isCorrect) {
        await _progressRepository.addXP(10);
      }
      
      await _progressRepository.saveProgress();

      // emit(KanaSuccess(isCorrect: isCorrect)); // Раскомментируй и подставь свой стейт
    } catch (e) {
      print('Error in KanaBloc: $e');
    }
  }
}