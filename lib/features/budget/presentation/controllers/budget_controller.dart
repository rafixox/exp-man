import 'package:flutter/foundation.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/usecases/budget_usecases.dart';

/// Presentation state for the monthly budget.
class BudgetController extends ChangeNotifier {
  final GetBudget getBudget;
  final SetBudget setBudget;

  BudgetController({required this.getBudget, required this.setBudget});

  double _budget = AppConstants.defaultBudget;

  double get budget => _budget;

  Future<void> load() async {
    _budget = await getBudget();
    notifyListeners();
  }

  Future<void> set(double value) async {
    await setBudget(value);
    _budget = value;
    notifyListeners();
  }
}
