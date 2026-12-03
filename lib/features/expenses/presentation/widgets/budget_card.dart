import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';

/// Yellow monthly-budget card with progress bar and a change button.
class BudgetCard extends StatelessWidget {
  final double budget;
  final double monthTotal;
  final VoidCallback onChangeBudget;

  const BudgetCard({
    super.key,
    required this.budget,
    required this.monthTotal,
    required this.onChangeBudget,
  });

  @override
  Widget build(BuildContext context) {
    final double left =
        budget - monthTotal < 0 ? 0.0 : budget - monthTotal;
    final double pct = budget > 0
        ? (monthTotal / budget).clamp(0.0, 1.0).toDouble()
        : 0.0;

    return Container(
      color: AppColors.yellow,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('monthly budget', style: candy(22)),
                  Text(
                    '${money(budget)} / month · ${money(left)} left',
                    style: candy(15, weight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            candyButton('change it', Colors.white, onChangeBudget),
          ]),
          const SizedBox(height: 14),
          Container(
            height: 18,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.ink, width: 3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: pct == 0 ? 0.02 : pct,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cobalt,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${(pct * 100).round()}% of your budget used',
            style: candy(14, weight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
