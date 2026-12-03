import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../budget/presentation/controllers/budget_controller.dart';
import '../../../data_management/domain/repositories/backup_repository.dart';
import '../../../onboarding/presentation/controllers/onboarding_controller.dart';
import '../../domain/entities/expense.dart';
import '../controllers/expenses_controller.dart';
import 'add_expense_page.dart';
import 'home_page.dart';
import 'receipts_page.dart';
import '../../../data_management/presentation/pages/data_page.dart';

/// Bottom-nav shell: Home / Receipts / Your Data, with the + button
/// opening the add-expense page.
class MainScreen extends StatefulWidget {
  final ExpensesController expensesController;
  final BudgetController budgetController;
  final OnboardingController onboardingController;
  final BackupRepository backupRepository;

  const MainScreen({
    super.key,
    required this.expensesController,
    required this.budgetController,
    required this.onboardingController,
    required this.backupRepository,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0;

  Future<void> _openAdd({Expense? existing}) async {
    final result = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpensePage(
          existing: existing,
          expenses: widget.expensesController.expenses,
        ),
      ),
    );
    if (result == null) return;
    if (existing != null) {
      await widget.expensesController.update(result);
    } else {
      await widget.expensesController.add(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tab == 0
          ? HomePage(
              expensesController: widget.expensesController,
              budgetController: widget.budgetController,
              onEdit: (e) => _openAdd(existing: e),
            )
          : _tab == 1
              ? ReceiptsPage(
                  controller: widget.expensesController,
                  onEdit: (e) => _openAdd(existing: e),
                )
              : DataPage(
                  expensesController: widget.expensesController,
                  budgetController: widget.budgetController,
                  onboardingController: widget.onboardingController,
                  backupRepository: widget.backupRepository,
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAdd(),
        backgroundColor: AppColors.tangerine,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
          side: const BorderSide(color: AppColors.ink, width: 3),
        ),
        child: const Icon(Icons.add, color: AppColors.ink, size: 32),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.cobalt,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: candy(13, weight: FontWeight.w700),
        unselectedLabelStyle: candy(13, weight: FontWeight.w700),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'receipts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'your data',
          ),
        ],
      ),
    );
  }
}
