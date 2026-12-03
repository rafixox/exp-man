import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Local-only storage for the onboarding flag.
class OnboardingLocalDataSource {
  final SharedPreferences prefs;

  const OnboardingLocalDataSource(this.prefs);

  Future<bool> load() async =>
      prefs.getBool(AppConstants.onboardingDoneKey) ?? false;

  Future<void> save(bool done) async =>
      prefs.setBool(AppConstants.onboardingDoneKey, done);
}
