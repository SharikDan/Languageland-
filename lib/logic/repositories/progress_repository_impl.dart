// IMPORTANT: Check the path to AppState!
import '../../logic/services/app_state.dart'; // <-- Auto-detected path
import 'progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  @override
  Future<void> recordAnswer(bool isCorrect) async {
    // TODO: Раскомментируй и проверь имя метода в твоём AppState
    // AppState.recordAnswer(isCorrect);
    print('Record answer: ' + isCorrect.toString());
  }

  @override
  Future<void> addXP(int amount) async {
    // TODO: Раскомментируй и проверь имя метода в твоём AppState
    // AppState.addXP(amount);
    print('Add XP: ' + amount.toString());
  }

  @override
  Future<void> saveProgress() async {
    // TODO: Раскомментируй и проверь имя метода в твоём AppState
    // AppState.save();
    print('Progress saved');
  }
}