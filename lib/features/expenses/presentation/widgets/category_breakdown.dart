import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/usecases/get_month_summary.dart';
import 'category_colors.dart';

/// Cobalt "where it went" section: one row per category, highest first.
class CategoryBreakdown extends StatelessWidget {
  final MonthSummary summary;

  const CategoryBreakdown({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cobalt,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('where it', style: candy(36, color: Colors.white)),
          Text('went', style: candy(36, color: Colors.white)),
          const SizedBox(height: 16),
          if (summary.byCategory.isEmpty)
            Text(
              'Nothing logged yet this month. Tap + to add your first one.',
              style: candy(16, color: Colors.white, weight: FontWeight.w600, height: 1.3),
            ),
          for (final entry in summary.byCategory)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: categoryColor(entry.key),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    entry.key,
                    style: candy(16, color: Colors.white, weight: FontWeight.w700),
                  ),
                ),
                Text(money(entry.value), style: candy(16, color: Colors.white)),
              ]),
            ),
        ],
      ),
    );
  }
}
