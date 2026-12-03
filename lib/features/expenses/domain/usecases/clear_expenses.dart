import '../repositories/expense_repository.dart';

class ClearExpenses {
  final ExpenseRepository repository;
  const ClearExpenses(this.repository);

  Future<void> call() => repository.clearAll();
}
