import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../../budget/presentation/controllers/budget_controller.dart';
import '../../../budget/presentation/widgets/change_budget_dialog.dart';
import '../../domain/entities/expense.dart';
import '../controllers/expenses_controller.dart';
import '../widgets/budget_card.dart';
import '../widgets/category_breakdown.dart';
import '../widgets/expense_row.dart';

/// Home tab: bubblegum hero with the month total, yellow budget card,
/// cobalt breakdown by category, and the 5 most recent expenses.
class HomePage extends StatelessWidget {
  final ExpensesController expensesController;
  final BudgetController budgetController;
  final ValueChanged<Expense> onEdit;

  const HomePage({
    super.key,
    required this.expensesController,
    required this.budgetController,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([expensesController, budgetController]),
      builder: (context, _) {
        final now = DateTime.now();
        final summary = expensesController.monthSummary(now);
        final budget = budgetController.budget;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: AppColors.bubblegum,
                padding: const EdgeInsets.fromLTRB(22, 64, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('spend', style: candy(56)),
                    Row(children: [
                      pillWord('smart', AppColors.lime),
                      const SizedBox(width: 10),
                      Text('this', style: candy(56)),
                    ]),
                    Text('month', style: candy(56)),
                    const SizedBox(height: 16),
                    Text(
                      monthYear(now),
                      style: candy(16, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(money(summary.total), style: candy(52)),
                    Text(
                      '${summary.count} expense${summary.count == 1 ? '' : 's'} this month',
                      style: candy(16, weight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              BudgetCard(
                budget: budget,
                monthTotal: summary.total,
                onChangeBudget: () async {
                  final value =
                      await showChangeBudgetDialog(context, budget);
                  if (value != null) {
                    await budgetController.set(value);
                  }
                },
              ),
              CategoryBreakdown(summary: summary),
              Container(
                color: AppColors.paper,
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('recent', style: candy(28)),
                    const SizedBox(height: 12),
                    if (expensesController.expenses.isEmpty)
                      Text(
                        'No expenses yet — your first one takes about 10 seconds.',
                        style: candy(16, weight: FontWeight.w600, height: 1.3),
                      ),
                    for (final e in expensesController.expenses.take(5))
                      ExpenseRow(expense: e, onEdit: onEdit),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
