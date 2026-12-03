abstract class OnboardingRepository {
  Future<bool> isDone();
  Future<void> markDone();
  Future<void> reset();
}
