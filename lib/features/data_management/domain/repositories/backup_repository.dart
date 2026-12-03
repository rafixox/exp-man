import '../../../expenses/domain/entities/expense.dart';

class ImportResult {
  final int added;
  const ImportResult(this.added);

  String get message =>
      'Imported $added expense${added == 1 ? '' : 's'}.';
}

abstract class BackupRepository {
  String exportJson(List<Expense> expenses, double budget);
  String exportCsv(List<Expense> expenses);
  Future<void> shareJson(List<Expense> expenses, double budget);
  Future<void> shareCsv(List<Expense> expenses);

  Future<ImportResult?> importFile();
}
