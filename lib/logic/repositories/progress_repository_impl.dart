// IMPORTANT: Check the path to AppState!
import '../../data/app_state.dart'; // <-- CHECK THIS PATH!
import 'progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  @override
  Future<void> recordAnswer(bool isCorrect) async {
    print('Record answer: ' + isCorrect.toString());
  }

  @override
  Future<void> addXP(int amount) async {
    print('Add XP: ' + amount.toString());
  }

  @override
  Future<void> saveProgress() async {
    print('Progress saved');
  }
}
