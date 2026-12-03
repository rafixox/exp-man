import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/providers/core_providers.dart';
import '../data/datasources/budget_local_datasource.dart';
import '../data/repositories/budget_repository_impl.dart';
import '../domain/repositories/budget_repository.dart';
import '../domain/usecases/budget_usecases.dart';

final budgetRepositoryProvider = Provider<BudgetRepository>((ref) {
  return BudgetRepositoryImpl(
    BudgetLocalDataSource(ref.watch(sharedPreferencesProvider)),
  );
});

final getBudgetProvider = Provider<GetBudget>(
  (ref) => GetBudget(ref.watch(budgetRepositoryProvider)),
);

final setBudgetProvider = Provider<SetBudget>(
  (ref) => SetBudget(ref.watch(budgetRepositoryProvider)),
);

final budgetProvider =
    NotifierProvider<BudgetNotifier, double>(BudgetNotifier.new);

class BudgetNotifier extends Notifier<double> {
  @override
  double build() => AppConstants.defaultBudget;

  Future<void> load() async {
    state = await ref.read(getBudgetProvider)();
  }

  Future<void> set(double value) async {
    await ref.read(setBudgetProvider)(value);
    state = value;
  }
}
