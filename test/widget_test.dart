import 'package:expense_manager/app.dart';
import 'package:expense_manager/features/budget/data/datasources/budget_local_datasource.dart';
import 'package:expense_manager/features/budget/data/repositories/budget_repository_impl.dart';
import 'package:expense_manager/features/budget/domain/usecases/budget_usecases.dart';
import 'package:expense_manager/features/budget/presentation/controllers/budget_controller.dart';
import 'package:expense_manager/features/data_management/data/repositories/backup_repository_impl.dart';
import 'package:expense_manager/features/expenses/data/datasources/expense_local_datasource.dart';
import 'package:expense_manager/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:expense_manager/features/expenses/domain/usecases/add_expense.dart';
import 'package:expense_manager/features/expenses/domain/usecases/clear_expenses.dart';
import 'package:expense_manager/features/expenses/domain/usecases/delete_expense.dart';
import 'package:expense_manager/features/expenses/domain/usecases/get_expenses.dart';
import 'package:expense_manager/features/expenses/domain/usecases/get_month_summary.dart';
import 'package:expense_manager/features/expenses/domain/usecases/update_expense.dart';
import 'package:expense_manager/features/expenses/presentation/controllers/expenses_controller.dart';
import 'package:expense_manager/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:expense_manager/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:expense_manager/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:expense_manager/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Expense Manager builds', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final expenseRepository =
        ExpenseRepositoryImpl(ExpenseLocalDataSource(prefs));
    final budgetRepository =
        BudgetRepositoryImpl(BudgetLocalDataSource(prefs));
    final onboardingRepository =
        OnboardingRepositoryImpl(OnboardingLocalDataSource(prefs));

    await tester.pumpWidget(ExpenseApp(
      expensesController: ExpensesController(
        getExpenses: GetExpenses(expenseRepository),
        addExpense: AddExpense(expenseRepository),
        updateExpense: UpdateExpense(expenseRepository),
        deleteExpense: DeleteExpense(expenseRepository),
        clearExpenses: ClearExpenses(expenseRepository),
        getMonthSummary: GetMonthSummary(),
      ),
      budgetController: BudgetController(
        getBudget: GetBudget(budgetRepository),
        setBudget: SetBudget(budgetRepository),
      ),
      onboardingController: OnboardingController(
        isOnboardingDone: IsOnboardingDone(onboardingRepository),
        completeOnboarding: CompleteOnboarding(onboardingRepository),
        resetOnboarding: ResetOnboarding(onboardingRepository),
      ),
      backupRepository: BackupRepositoryImpl(
        expenseRepository: expenseRepository,
        budgetRepository: budgetRepository,
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('log it in'), findsOneWidget);
  });
}
