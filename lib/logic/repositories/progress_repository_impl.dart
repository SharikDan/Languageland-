import 'package:ayas_languageland/logic/services/app_state.dart';
import 'progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  @override
  Future<void> recordAnswer(bool isCorrect) async {
    // Вызываем существующий метод AppState
    AppState.recordAnswer('current_card', isCorrect);
  }

  @override
  Future<void> addXP(int amount) async {
    AppState.addXP(amount);
  }

  @override
  Future<void> saveProgress() async {
    await AppState.save();
  }
}