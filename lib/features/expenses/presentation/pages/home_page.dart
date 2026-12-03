import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../../budget/presentation/widgets/change_budget_dialog.dart';
import '../../../budget/providers/budget_providers.dart';
import '../../domain/entities/expense.dart';
import '../../providers/expense_providers.dart';
import '../widgets/budget_card.dart';
import '../widgets/category_breakdown.dart';
import '../widgets/expense_row.dart';

class HomePage extends ConsumerWidget {
  final ValueChanged<Expense> onEdit;

  const HomePage({super.key, required this.onEdit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final summary = ref.watch(currentMonthSummaryProvider);
    final budget = ref.watch(budgetProvider);
    final expenses = ref.watch(expensesProvider);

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
              final value = await showChangeBudgetDialog(context, budget);
              if (value != null) {
                await ref.read(budgetProvider.notifier).set(value);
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
                if (expenses.isEmpty)
                  Text(
                    'No expenses yet — your first one takes about 10 seconds.',
                    style: candy(16, weight: FontWeight.w600, height: 1.3),
                  ),
                for (final e in expenses.take(5))
                  ExpenseRow(expense: e, onEdit: onEdit),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
