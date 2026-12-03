import '../repositories/budget_repository.dart';

class GetBudget {
  final BudgetRepository repository;
  const GetBudget(this.repository);

  Future<double> call() => repository.getBudget();
}

class SetBudget {
  final BudgetRepository repository;
  const SetBudget(this.repository);

  Future<void> call(double value) => repository.setBudget(value);
}
