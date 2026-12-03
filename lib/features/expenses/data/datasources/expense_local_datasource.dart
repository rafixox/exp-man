import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/app_constants.dart';
import '../models/expense_model.dart';

/// Local-only storage for expenses. Everything lives in
/// SharedPreferences on this phone — no server, no cloud.
class ExpenseLocalDataSource {
  final SharedPreferences prefs;

  const ExpenseLocalDataSource(this.prefs);

  Future<List<ExpenseModel>> loadAll() async {
    final raw = prefs.getString(AppConstants.expensesKey);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => ExpenseModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveAll(List<ExpenseModel> expenses) async {
    await prefs.setString(
      AppConstants.expensesKey,
      jsonEncode(expenses.map((e) => e.toJson()).toList()),
    );
  }
}
