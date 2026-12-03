/// App-wide constants: categories, storage keys and defaults.
class AppConstants {
  AppConstants._();

  static const List<String> categories = [
    'food & drink',
    'transport',
    'shopping',
    'bills',
    'fun',
    'health',
    'other',
  ];

  static const double defaultBudget = 500;
  static const String defaultCategory = 'food & drink';

  // SharedPreferences keys (kept stable so existing installs keep their data).
  static const String expensesKey = 'expenses_v1';
  static const String budgetKey = 'budget';
  static const String onboardingDoneKey = 'onboarding_done';
}
