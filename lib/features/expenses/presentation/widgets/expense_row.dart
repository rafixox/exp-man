import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/expense.dart';
import 'category_colors.dart';

/// One expense row: coloured category square, title, category + date,
/// note, amount. Tapping opens the edit page.
class ExpenseRow extends StatelessWidget {
  final Expense expense;
  final ValueChanged<Expense> onEdit;

  const ExpenseRow({super.key, required this.expense, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onEdit(expense),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.ink, width: 3),
          boxShadow: const [
            BoxShadow(color: AppColors.ink, offset: Offset(4, 4)),
          ],
        ),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: categoryColor(expense.category),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.ink, width: 2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(expense.title, style: candy(17)),
                Text(
                  '${expense.category} · ${receiptDate(expense.date)}',
                  style: candy(
                    13,
                    weight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                if (expense.note.isNotEmpty)
                  Text(
                    expense.note,
                    style: candy(
                      13,
                      weight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
              ],
            ),
          ),
          Text(money(expense.amount), style: candy(18)),
        ]),
      ),
    );
  }
}
