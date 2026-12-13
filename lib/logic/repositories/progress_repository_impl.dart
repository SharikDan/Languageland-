// ВАЖНО: Проверьте путь к AppState!
import '../../data/app_state.dart'; // <-- ПРОВЕРЬТЕ ЭТОТ ПУТЬ!
import 'progress_repository.dart';
class ProgressRepositoryImpl implements ProgressRepository {
  @override
  Future<void> recordAnswer(bool isCorrect) async {
    // Замените на: AppState.recordAnswer(isCorrect);
    print('Запись ответа: ' + isCorrect.toString());
  }
  @override
  Future<void> addXP(int amount) async {
    // Замените на: AppState.addXP(amount);
    print('Добавлено XP: ' + amount.toString());
  }
  @override
  Future<void> saveProgress() async {
    // Замените на: AppState.save();
    print('Прогресс сохранен');
  }
}
