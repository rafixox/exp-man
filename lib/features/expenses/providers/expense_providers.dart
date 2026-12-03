import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../data/datasources/expense_local_datasource.dart';
import '../data/repositories/expense_repository_impl.dart';
import '../domain/entities/expense.dart';
import '../domain/repositories/expense_repository.dart';
import '../domain/usecases/add_expense.dart';
import '../domain/usecases/clear_expenses.dart';
import '../domain/usecases/delete_expense.dart';
import '../domain/usecases/get_expenses.dart';
import '../domain/usecases/get_month_summary.dart';
import '../domain/usecases/update_expense.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepositoryImpl(
    ExpenseLocalDataSource(ref.watch(sharedPreferencesProvider)),
  );
});

final getExpensesProvider = Provider<GetExpenses>(
  (ref) => GetExpenses(ref.watch(expenseRepositoryProvider)),
);

final addExpenseProvider = Provider<AddExpense>(
  (ref) => AddExpense(ref.watch(expenseRepositoryProvider)),
);

final updateExpenseProvider = Provider<UpdateExpense>(
  (ref) => UpdateExpense(ref.watch(expenseRepositoryProvider)),
);

final deleteExpenseProvider = Provider<DeleteExpense>(
  (ref) => DeleteExpense(ref.watch(expenseRepositoryProvider)),
);

final clearExpensesProvider = Provider<ClearExpenses>(
  (ref) => ClearExpenses(ref.watch(expenseRepositoryProvider)),
);

final getMonthSummaryProvider = Provider<GetMonthSummary>(
  (ref) => GetMonthSummary(),
);

final expensesProvider =
    NotifierProvider<ExpensesNotifier, List<Expense>>(ExpensesNotifier.new);

final currentMonthSummaryProvider = Provider<MonthSummary>((ref) {
  return ref.watch(getMonthSummaryProvider)(
    ref.watch(expensesProvider),
    DateTime.now(),
  );
});

class ExpensesNotifier extends Notifier<List<Expense>> {
  @override
  List<Expense> build() => [];

  Future<void> load() async {
    state = await ref.read(getExpensesProvider)();
  }

  Future<void> add(Expense expense) async {
    await ref.read(addExpenseProvider)(expense);
    state = [expense, ...state];
  }

  Future<void> update(Expense expense) async {
    await ref.read(updateExpenseProvider)(expense);
    state = [
      for (final item in state)
        if (item.id == expense.id) expense else item,
    ];
  }

  Future<void> delete(String id) async {
    await ref.read(deleteExpenseProvider)(id);
    state = state.where((item) => item.id != id).toList();
  }

  Future<void> clearAll() async {
    await ref.read(clearExpensesProvider)();
    state = [];
  }
}
