/// Domain contract for the first-launch onboarding flag.
abstract class OnboardingRepository {
  Future<bool> isDone();
  Future<void> markDone();
  Future<void> reset();
}
