import '../entities/expense.dart';

/// Domain contract for expense storage. The presentation layer only
/// talks to this interface (through use cases) — never to
/// SharedPreferences or any concrete data source.
abstract class ExpenseRepository {
  Future<List<Expense>> getAll();
  Future<void> add(Expense expense);
  Future<void> update(Expense expense);
  Future<void> delete(String id);
  Future<void> clearAll();
}
