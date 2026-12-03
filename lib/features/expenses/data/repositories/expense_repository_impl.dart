import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expense_local_datasource.dart';
import '../models/expense_model.dart';

/// The only place that knows expenses are stored in SharedPreferences.
class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDataSource dataSource;

  const ExpenseRepositoryImpl(this.dataSource);

  @override
  Future<List<Expense>> getAll() => dataSource.loadAll();

  @override
  Future<void> add(Expense expense) async {
    final all = await dataSource.loadAll();
    all.insert(0, ExpenseModel.fromEntity(expense));
    await dataSource.saveAll(all);
  }

  @override
  Future<void> update(Expense expense) async {
    final all = await dataSource.loadAll();
    final index = all.indexWhere((e) => e.id == expense.id);
    if (index >= 0) {
      all[index] = ExpenseModel.fromEntity(expense);
      await dataSource.saveAll(all);
    }
  }

  @override
  Future<void> delete(String id) async {
    final all = await dataSource.loadAll();
    all.removeWhere((e) => e.id == id);
    await dataSource.saveAll(all);
  }

  @override
  Future<void> clearAll() => dataSource.saveAll([]);
}
