import '../repositories/onboarding_repository.dart';

class IsOnboardingDone {
  final OnboardingRepository repository;
  const IsOnboardingDone(this.repository);

  Future<bool> call() => repository.isDone();
}

class CompleteOnboarding {
  final OnboardingRepository repository;
  const CompleteOnboarding(this.repository);

  Future<void> call() => repository.markDone();
}

class ResetOnboarding {
  final OnboardingRepository repository;
  const ResetOnboarding(this.repository);

  Future<void> call() => repository.reset();
}
