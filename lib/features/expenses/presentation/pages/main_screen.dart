import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/expense.dart';
import '../../providers/expense_providers.dart';
import 'add_expense_page.dart';
import 'home_page.dart';
import 'receipts_page.dart';
import '../../../data_management/presentation/pages/data_page.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _tab = 0;

  Future<void> _openAdd({Expense? existing}) async {
    final expenses = ref.read(expensesProvider);
    final result = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpensePage(
          existing: existing,
          expenses: expenses,
        ),
      ),
    );
    if (result == null) return;
    final notifier = ref.read(expensesProvider.notifier);
    if (existing != null) {
      await notifier.update(result);
    } else {
      await notifier.add(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tab == 0
          ? HomePage(onEdit: (e) => _openAdd(existing: e))
          : _tab == 1
              ? ReceiptsPage(onEdit: (e) => _openAdd(existing: e))
              : const DataPage(),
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
