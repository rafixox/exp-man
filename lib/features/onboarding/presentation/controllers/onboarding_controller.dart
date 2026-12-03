import 'package:flutter/foundation.dart';

import '../../domain/usecases/onboarding_usecases.dart';

/// Presentation state for the first-launch onboarding flag.
class OnboardingController extends ChangeNotifier {
  final IsOnboardingDone isOnboardingDone;
  final CompleteOnboarding completeOnboarding;
  final ResetOnboarding resetOnboarding;

  OnboardingController({
    required this.isOnboardingDone,
    required this.completeOnboarding,
    required this.resetOnboarding,
  });

  bool _isDone = false;

  bool get isDone => _isDone;

  Future<void> load() async {
    _isDone = await isOnboardingDone();
    notifyListeners();
  }

  Future<void> complete() async {
    await completeOnboarding();
    _isDone = true;
    notifyListeners();
  }

  Future<void> reset() async {
    await resetOnboarding();
    _isDone = false;
    notifyListeners();
  }
}
