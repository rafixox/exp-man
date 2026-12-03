import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../data/datasources/onboarding_local_datasource.dart';
import '../data/repositories/onboarding_repository_impl.dart';
import '../domain/repositories/onboarding_repository.dart';
import '../domain/usecases/onboarding_usecases.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  return OnboardingRepositoryImpl(
    OnboardingLocalDataSource(ref.watch(sharedPreferencesProvider)),
  );
});

final isOnboardingDoneProvider = Provider<IsOnboardingDone>(
  (ref) => IsOnboardingDone(ref.watch(onboardingRepositoryProvider)),
);

final completeOnboardingProvider = Provider<CompleteOnboarding>(
  (ref) => CompleteOnboarding(ref.watch(onboardingRepositoryProvider)),
);

final resetOnboardingProvider = Provider<ResetOnboarding>(
  (ref) => ResetOnboarding(ref.watch(onboardingRepositoryProvider)),
);

final onboardingProvider =
    NotifierProvider<OnboardingNotifier, bool>(OnboardingNotifier.new);

class OnboardingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  Future<void> load() async {
    state = await ref.read(isOnboardingDoneProvider)();
  }

  Future<void> complete() async {
    await ref.read(completeOnboardingProvider)();
    state = true;
  }

  Future<void> reset() async {
    await ref.read(resetOnboardingProvider)();
    state = false;
  }
}
