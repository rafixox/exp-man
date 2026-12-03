import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Local-only storage for the monthly budget.
class BudgetLocalDataSource {
  final SharedPreferences prefs;

  const BudgetLocalDataSource(this.prefs);

  Future<double> load() async =>
      prefs.getDouble(AppConstants.budgetKey) ?? AppConstants.defaultBudget;

  Future<void> save(double value) async =>
      prefs.setDouble(AppConstants.budgetKey, value);
}
