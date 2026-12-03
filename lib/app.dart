import 'package:flutter/material.dart';

import 'core/constants/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/budget/presentation/controllers/budget_controller.dart';
import 'features/expenses/presentation/controllers/expenses_controller.dart';
import 'features/expenses/presentation/pages/main_screen.dart';
import 'features/data_management/domain/repositories/backup_repository.dart';
import 'features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';

/// App widget. Loads the three controllers once, then shows onboarding
/// on first launch and the main screen afterwards.
class ExpenseApp extends StatefulWidget {
  final ExpensesController expensesController;
  final BudgetController budgetController;
  final OnboardingController onboardingController;
  final BackupRepository backupRepository;

  const ExpenseApp({
    super.key,
    required this.expensesController,
    required this.budgetController,
    required this.onboardingController,
    required this.backupRepository,
  });

  @override
  State<ExpenseApp> createState() => _ExpenseAppState();
}

class _ExpenseAppState extends State<ExpenseApp> {
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await Future.wait([
      widget.expensesController.load(),
      widget.budgetController.load(),
      widget.onboardingController.load(),
    ]);
    if (mounted) setState(() => _loaded = true);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Manager',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: !_loaded
          ? const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: AppColors.cobalt),
              ),
            )
          : AnimatedBuilder(
              animation: widget.onboardingController,
              builder: (context, _) {
                return widget.onboardingController.isDone
                    ? MainScreen(
                        expensesController: widget.expensesController,
                        budgetController: widget.budgetController,
                        onboardingController: widget.onboardingController,
                        backupRepository: widget.backupRepository,
                      )
                    : OnboardingPage(
                        budgetController: widget.budgetController,
                        expensesController: widget.expensesController,
                        onboardingController: widget.onboardingController,
                      );
              },
            ),
    );
  }
}
