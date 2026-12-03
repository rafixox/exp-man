import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/error/failures.dart';
import '../../../budget/domain/repositories/budget_repository.dart';
import '../../domain/repositories/backup_repository.dart';
import '../../../expenses/data/models/expense_model.dart';
import '../../../expenses/domain/entities/expense.dart';
import '../../../expenses/domain/repositories/expense_repository.dart';

/// Backup over the system share sheet and file picker. No Drive API,
/// no account — the user shares the exported file himself.
class BackupRepositoryImpl implements BackupRepository {
  final ExpenseRepository expenseRepository;
  final BudgetRepository budgetRepository;

  const BackupRepositoryImpl({
    required this.expenseRepository,
    required this.budgetRepository,
  });

  @override
  String exportJson(List<Expense> expenses, double budget) => jsonEncode({
        'app': 'Expense Manager',
        'version': 1,
        'budget': budget,
        'exportedAt': DateTime.now().toIso8601String(),
        'expenses': expenses
            .map((e) => ExpenseModel.fromEntity(e).toJson())
            .toList(),
      });

  @override
  String exportCsv(List<Expense> expenses) {
    final buffer = StringBuffer('title,amount,date,category,note\n');
    for (final e in expenses) {
      String q(String s) => '"${s.replaceAll('"', '""')}"';
      buffer.writeln(
        '${q(e.title)},${e.amount},${DateFormat('yyyy-MM-dd').format(e.date)},${q(e.category)},${q(e.note)}',
      );
    }
    return buffer.toString();
  }

  @override
  Future<void> shareJson(List<Expense> expenses, double budget) async {
    final bytes = utf8.encode(exportJson(expenses, budget));
    await Share.shareXFiles(
      [
        XFile.fromData(
          bytes,
          name: 'expenses-backup.json',
          mimeType: 'application/json',
        ),
      ],
      text: 'My expenses backup — share it to Drive, email, anywhere.',
    );
  }

  @override
  Future<void> shareCsv(List<Expense> expenses) async {
    final bytes = utf8.encode(exportCsv(expenses));
    await Share.shareXFiles(
      [
        XFile.fromData(
          bytes,
          name: 'expenses.csv',
          mimeType: 'text/csv',
        ),
      ],
    );
  }

  @override
  Future<ImportResult?> importFile() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json', 'csv'],
    );
    if (files.isEmpty) return null;
    final bytes = await files.first.xFile.readAsBytes();
    final text = utf8.decode(bytes);
    final name = files.first.name.toLowerCase();

    int added = 0;
    try {
      if (name.endsWith('.json')) {
        final data = jsonDecode(text);
        final list = data is Map
            ? (data['expenses'] as List? ?? [])
            : (data as List);
        for (final item in list) {
          await expenseRepository
              .add(ExpenseModel.fromJson(item as Map<String, dynamic>));
          added++;
        }
        if (data is Map && data['budget'] != null) {
          await budgetRepository
              .setBudget((data['budget'] as num).toDouble());
        }
      } else {
        final lines = const LineSplitter().convert(text);
        for (var i = 1; i < lines.length; i++) {
          final parts = lines[i].split(',');
          if (parts.length < 3) continue;
          await expenseRepository.add(Expense(
            id: '${DateTime.now().millisecondsSinceEpoch}_$i',
            title: parts[0].replaceAll('"', ''),
            amount: double.tryParse(parts[1]) ?? 0,
            date: DateTime.tryParse(parts[2]) ?? DateTime.now(),
            category:
                parts.length > 3 ? parts[3].replaceAll('"', '') : 'other',
            note: parts.length > 4 ? parts[4].replaceAll('"', '') : '',
          ));
          added++;
        }
      }
    } catch (e) {
      throw ImportFailure('Could not read that file: $e');
    }
    return ImportResult(added);
  }
}
