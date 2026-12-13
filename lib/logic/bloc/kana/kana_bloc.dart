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
    // Твоя логика инициализации
  }

  Future<void> _onCheck(KanaCheckEvent event, Emitter<KanaState> emit) async {
    try {
      // 1. Записываем ответ
      await _progressRepository.recordAnswer(event.isCorrect);
      
      // 2. Начисляем XP, если ответ верный
      if (event.isCorrect) {
        await _progressRepository.addXP(10);
      }
      
      // 3. Сохраняем прогресс
      await _progressRepository.saveProgress();

      // emit(ТвоеСостояниеУспеха()); // Раскомментируй и подставь свой стейт, если нужно
    } catch (e) {
      print('Error in KanaBloc: $e');
    }
  }
}