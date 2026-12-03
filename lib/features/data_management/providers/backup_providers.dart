import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../budget/providers/budget_providers.dart';
import '../../expenses/providers/expense_providers.dart';
import '../data/repositories/backup_repository_impl.dart';
import '../domain/repositories/backup_repository.dart';

final backupRepositoryProvider = Provider<BackupRepository>((ref) {
  return BackupRepositoryImpl(
    expenseRepository: ref.watch(expenseRepositoryProvider),
    budgetRepository: ref.watch(budgetRepositoryProvider),
  );
});
