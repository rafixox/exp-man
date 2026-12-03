/// Pure domain entity. No JSON, no Flutter, no storage knowledge —
/// the data layer maps to/from this.
class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final String note;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.note,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    DateTime? date,
    String? category,
    String? note,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      note: note ?? this.note,
    );
  }
}
