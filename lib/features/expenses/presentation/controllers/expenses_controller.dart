import 'package:flutter/foundation.dart';

import '../../domain/entities/expense.dart';
import '../../domain/usecases/add_expense.dart';
import '../../domain/usecases/clear_expenses.dart';
import '../../domain/usecases/delete_expense.dart';
import '../../domain/usecases/get_expenses.dart';
import '../../domain/usecases/get_month_summary.dart';
import '../../domain/usecases/update_expense.dart';

/// Presentation state for expenses. Talks only to use cases —
/// it never touches SharedPreferences or any data source.
class ExpensesController extends ChangeNotifier {
  final GetExpenses getExpenses;
  final AddExpense addExpense;
  final UpdateExpense updateExpense;
  final DeleteExpense deleteExpense;
  final ClearExpenses clearExpenses;
  final GetMonthSummary getMonthSummary;

  ExpensesController({
    required this.getExpenses,
    required this.addExpense,
    required this.updateExpense,
    required this.deleteExpense,
    required this.clearExpenses,
    required this.getMonthSummary,
  });

  List<Expense> _expenses = [];
  bool _isLoading = false;

  List<Expense> get expenses => List.unmodifiable(_expenses);
  bool get isLoading => _isLoading;

  MonthSummary monthSummary(DateTime month) =>
      getMonthSummary(_expenses, month);

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _expenses = await getExpenses();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> add(Expense expense) async {
    await addExpense(expense);
    _expenses.insert(0, expense);
    notifyListeners();
  }

  Future<void> update(Expense expense) async {
    await updateExpense(expense);
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index >= 0) {
      _expenses[index] = expense;
      notifyListeners();
    }
  }

  Future<void> delete(String id) async {
    await deleteExpense(id);
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  Future<void> clearAll() async {
    await clearExpenses();
    _expenses.clear();
    notifyListeners();
  }
}
