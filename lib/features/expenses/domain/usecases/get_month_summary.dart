import '../entities/expense.dart';

class MonthSummary {
  final double total;
  final int count;
  final List<MapEntry<String, double>> byCategory;

  const MonthSummary({
    required this.total,
    required this.count,
    required this.byCategory,
  });
}

class GetMonthSummary {
  MonthSummary call(List<Expense> expenses, DateTime month) {
    final monthExpenses = expenses
        .where((e) => e.date.year == month.year && e.date.month == month.month)
        .toList();
    final total = monthExpenses.fold(0.0, (sum, e) => sum + e.amount);
    final byCat = <String, double>{};
    for (final e in monthExpenses) {
      byCat[e.category] = (byCat[e.category] ?? 0) + e.amount;
    }
    final sorted = byCat.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return MonthSummary(
      total: total,
      count: monthExpenses.length,
      byCategory: sorted,
    );
  }
}
