/// Domain contract for the monthly budget.
abstract class BudgetRepository {
  Future<double> getBudget();
  Future<void> setBudget(double value);
}
