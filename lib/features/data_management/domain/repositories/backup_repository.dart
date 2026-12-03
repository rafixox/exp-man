import '../../../expenses/domain/entities/expense.dart';

/// Result of an import: how many expenses were added, if any.
class ImportResult {
  final int added;
  const ImportResult(this.added);

  String get message =>
      'Imported $added expense${added == 1 ? '' : 's'}.';
}

/// Domain contract for backup: export, share and import.
/// The user shares the exported file himself (e.g. to Drive) —
/// no cloud account is ever connected in code.
abstract class BackupRepository {
  String exportJson(List<Expense> expenses, double budget);
  String exportCsv(List<Expense> expenses);
  Future<void> shareJson(List<Expense> expenses, double budget);
  Future<void> shareCsv(List<Expense> expenses);
  /// Returns null when the user cancels the file picker.
  Future<ImportResult?> importFile();
}
