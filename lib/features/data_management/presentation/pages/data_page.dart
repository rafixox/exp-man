import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../../budget/presentation/controllers/budget_controller.dart';
import '../../../budget/presentation/widgets/change_budget_dialog.dart';
import '../../../expenses/presentation/controllers/expenses_controller.dart';
import '../../../onboarding/presentation/controllers/onboarding_controller.dart';
import '../../domain/repositories/backup_repository.dart';

/// Your Data tab: export / share / import, budget, replay onboarding,
/// clear all. Everything stays on this phone; the user shares the
/// exported file himself.
class DataPage extends StatelessWidget {
  final ExpensesController expensesController;
  final BudgetController budgetController;
  final OnboardingController onboardingController;
  final BackupRepository backupRepository;

  const DataPage({
    super.key,
    required this.expensesController,
    required this.budgetController,
    required this.onboardingController,
    required this.backupRepository,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([expensesController, budgetController]),
      builder: (context, _) {
        final expenses = expensesController.expenses;
        final budget = budgetController.budget;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('your data', style: candy(40)),
                const SizedBox(height: 8),
                Text(
                  'Saved on this phone only. Export a file and share it yourself — to Drive, email, anywhere. No account, no cloud.',
                  style: candy(16, weight: FontWeight.w600, height: 1.3),
                ),
                const SizedBox(height: 20),
                _row(
                  'export json',
                  'full backup, budget included',
                  AppColors.lime,
                  () => backupRepository.shareJson(expenses, budget),
                ),
                _row(
                  'export csv',
                  'open it in a spreadsheet',
                  Colors.white,
                  () => backupRepository.shareCsv(expenses),
                ),
                _row(
                  'share json',
                  'send the backup file via the share sheet',
                  AppColors.bubblegum,
                  () => backupRepository.shareJson(expenses, budget),
                ),
                _row(
                  'import json / csv',
                  'add expenses from a file you exported',
                  Colors.white,
                  () async {
                    try {
                      final result =
                          await backupRepository.importFile();
                      if (result != null) {
                        await expensesController.load();
                        await budgetController.load();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                result.message,
                                style: candy(15, color: Colors.white),
                              ),
                            ),
                          );
                        }
                      }
                    } on ImportFailure catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              e.message,
                              style: candy(15, color: Colors.white),
                            ),
                          ),
                        );
                      }
                    }
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  'monthly budget: ${money(budget)}',
                  style: candy(18),
                ),
                const SizedBox(height: 8),
                candyButton('change budget', AppColors.yellow, () async {
                  final value =
                      await showChangeBudgetDialog(context, budget);
                  if (value != null) {
                    await budgetController.set(value);
                  }
                }),
                const SizedBox(height: 20),
                _row(
                  'replay onboarding',
                  'see the 4 intro screens again',
                  Colors.white,
                  () => onboardingController.reset(),
                ),
                _row(
                  'clear all expenses',
                  'deletes everything on this phone',
                  Colors.white,
                  () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (c) => AlertDialog(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: const BorderSide(
                            color: AppColors.ink,
                            width: 3,
                          ),
                        ),
                        title: Text('clear everything?', style: candy(22)),
                        content: Text(
                          'This deletes all expenses on this phone. Export a backup first if you want to keep them.',
                          style: candy(16, weight: FontWeight.w600),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c, false),
                            child: Text('keep them', style: candy(16)),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(c, true),
                            child: Text(
                              'delete all',
                              style: candy(16, color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await expensesController.clearAll();
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _row(
    String label,
    String sub,
    Color bg,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.ink, width: 3),
          boxShadow: const [
            BoxShadow(color: AppColors.ink, offset: Offset(4, 4)),
          ],
        ),
        child: Row(children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: candy(19)),
                Text(
                  sub,
                  style: candy(
                    14,
                    weight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward, color: AppColors.ink),
        ]),
      ),
    );
  }
}
