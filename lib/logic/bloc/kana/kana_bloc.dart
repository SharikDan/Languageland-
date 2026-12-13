import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/progress_repository.dart';
// TODO: Add imports for your KanaEvent and KanaState
// import 'kana_event.dart';
// import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) {
    on<SubmitAnswerEvent>(_onSubmitAnswer);
  }

  Future<void> _onSubmitAnswer(
    SubmitAnswerEvent event,
    Emitter<KanaState> emit,
  ) async {
    try {
      emit(KanaLoading());

      await _progressRepository.recordAnswer(event.isCorrect);

      if (event.isCorrect) {
        await _progressRepository.addXP(10);
      }

      await _progressRepository.saveProgress();

      emit(KanaSuccess(isCorrect: event.isCorrect));
    } catch (e) {
      emit(KanaError(message: e.toString()));
    }
  }
}
