import 'package:intl/intl.dart';

String money(double value) => '\$${value.toStringAsFixed(2)}';

/// Day key used to mark calendar days that have expenses, e.g. 2026-12-02.
String dayKey(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

String monthYear(DateTime date) =>
    DateFormat('MMMM yyyy').format(date).toLowerCase();

String shortDate(DateTime date) => DateFormat('MMM d, yyyy').format(date);

String receiptDate(DateTime date) => DateFormat('dd MMM yyyy').format(date);
