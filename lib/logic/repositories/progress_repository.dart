abstract class ProgressRepository {
  Future<void> recordAnswer(bool isCorrect);
  Future<void> addXP(int amount);
  Future<void> saveProgress();
}
