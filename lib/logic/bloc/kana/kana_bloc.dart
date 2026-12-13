import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/progress_repository.dart';
import 'kana_event.dart';
import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) {
    on<KanaInitEvent>(_onInit);
    on<KanaSwitchModeEvent>(_onAnswer);
  }

  void _onInit(KanaInitEvent event, Emitter<KanaState> emit) {
    // Логика инициализации
  }

  Future<void> _onAnswer(
    KanaSwitchModeEvent event,
    Emitter<KanaState> emit,
  ) async {
    try {
      bool isCorrect = event.isCorrect;

      await _progressRepository.recordAnswer(isCorrect);

      if (isCorrect) {
        await _progressRepository.addXP(10);
      }

      await _progressRepository.saveProgress();

      // emit(ТвоеСостояниеУспеха()); // Раскомментируй при необходимости
    } catch (e) {
      print('Error in KanaBloc: ' + e.toString());
    }
  }
}