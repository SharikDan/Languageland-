import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/progress_repository.dart';
import 'kana_event.dart';
import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) {
    on<KanaInitEvent>(_onSubmitAnswer);
  }

  Future<void> _onSubmitAnswer(
    KanaInitEvent event,
    Emitter<KanaState> emit,
  ) async {
    try {
      // emit(KanaLoading()); // Раскомментируй, если есть такой стейт

      await _progressRepository.recordAnswer(event.isCorrect);

      if (event.isCorrect) {
        await _progressRepository.addXP(10);
      }

      await _progressRepository.saveProgress();

      // emit(KanaSuccess(isCorrect: event.isCorrect)); // Раскомментируй, если есть такой стейт
    } catch (e) {
      // emit(KanaError(message: e.toString())); // Раскомментируй, если есть такой стейт
      print('Error in KanaBloc: ' + e.toString());
    }
  }
}