import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'features/budget/data/datasources/budget_local_datasource.dart';
import 'features/budget/data/repositories/budget_repository_impl.dart';
import 'features/budget/domain/usecases/budget_usecases.dart';
import 'features/budget/presentation/controllers/budget_controller.dart';
import 'features/data_management/data/repositories/backup_repository_impl.dart';
import 'features/expenses/data/datasources/expense_local_datasource.dart';
import 'features/expenses/data/repositories/expense_repository_impl.dart';
import 'features/expenses/domain/usecases/add_expense.dart';
import 'features/expenses/domain/usecases/clear_expenses.dart';
import 'features/expenses/domain/usecases/delete_expense.dart';
import 'features/expenses/domain/usecases/get_expenses.dart';
import 'features/expenses/domain/usecases/get_month_summary.dart';
import 'features/expenses/domain/usecases/update_expense.dart';
import 'features/expenses/presentation/controllers/expenses_controller.dart';
import 'features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'features/onboarding/presentation/controllers/onboarding_controller.dart';

/// Composition root: wires data sources -> repositories -> use cases
/// -> controllers, then runs the app. Nothing else in the codebase
/// constructs these dependencies.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // Expenses feature
  final expenseRepository = ExpenseRepositoryImpl(
    ExpenseLocalDataSource(prefs),
  );
  final expensesController = ExpensesController(
    getExpenses: GetExpenses(expenseRepository),
    addExpense: AddExpense(expenseRepository),
    updateExpense: UpdateExpense(expenseRepository),
    deleteExpense: DeleteExpense(expenseRepository),
    clearExpenses: ClearExpenses(expenseRepository),
    getMonthSummary: GetMonthSummary(),
  );

  // Budget feature
  final budgetRepository = BudgetRepositoryImpl(
    BudgetLocalDataSource(prefs),
  );
  final budgetController = BudgetController(
    getBudget: GetBudget(budgetRepository),
    setBudget: SetBudget(budgetRepository),
  );

  // Onboarding feature
  final onboardingRepository = OnboardingRepositoryImpl(
    OnboardingLocalDataSource(prefs),
  );
  final onboardingController = OnboardingController(
    isOnboardingDone: IsOnboardingDone(onboardingRepository),
    completeOnboarding: CompleteOnboarding(onboardingRepository),
    resetOnboarding: ResetOnboarding(onboardingRepository),
  );

  // Backup (export / share / import)
  final backupRepository = BackupRepositoryImpl(
    expenseRepository: expenseRepository,
    budgetRepository: budgetRepository,
  );

  runApp(
    ExpenseApp(
      expensesController: expensesController,
      budgetController: budgetController,
      onboardingController: onboardingController,
      backupRepository: backupRepository,
    ),
  );
}
