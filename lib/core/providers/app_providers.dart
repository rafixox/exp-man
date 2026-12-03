import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/budget/providers/budget_providers.dart';
import '../../features/expenses/providers/expense_providers.dart';
import '../../features/onboarding/providers/onboarding_providers.dart';

final initializationProvider = FutureProvider<void>((ref) async {
  await Future.wait([
    ref.read(expensesProvider.notifier).load(),
    ref.read(budgetProvider.notifier).load(),
    ref.read(onboardingProvider.notifier).load(),
  ]);
});
