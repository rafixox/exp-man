import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/expense.dart';
import '../controllers/expenses_controller.dart';
import '../widgets/expense_row.dart';

/// Receipts tab: search, category filter chips, swipe left to delete,
/// tap to edit.
class ReceiptsPage extends StatefulWidget {
  final ExpensesController controller;
  final ValueChanged<Expense> onEdit;

  const ReceiptsPage({
    super.key,
    required this.controller,
    required this.onEdit,
  });

  @override
  State<ReceiptsPage> createState() => _ReceiptsPageState();
}

class _ReceiptsPageState extends State<ReceiptsPage> {
  String _query = '';
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final list = widget.controller.expenses.where((e) {
          final matchesQuery = _query.isEmpty ||
              e.title.toLowerCase().contains(_query.toLowerCase()) ||
              e.note.toLowerCase().contains(_query.toLowerCase());
          final matchesFilter =
              _filter == 'all' || e.category == _filter;
          return matchesQuery && matchesFilter;
        }).toList();

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('receipts', style: candy(40)),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  style: candy(17, weight: FontWeight.w600),
                  decoration: InputDecoration(
                    hintText: 'search expenses',
                    prefixIcon:
                        const Icon(Icons.search, color: AppColors.ink),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: AppColors.ink,
                        width: 3,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: AppColors.ink,
                        width: 3,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (final c in ['all', ...AppConstants.categories])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            c,
                            style: candy(
                              14,
                              weight: FontWeight.w700,
                              color: _filter == c
                                  ? Colors.white
                                  : AppColors.ink,
                            ),
                          ),
                          selected: _filter == c,
                          selectedColor: AppColors.cobalt,
                          backgroundColor: Colors.white,
                          side: const BorderSide(
                            color: AppColors.ink,
                            width: 2,
                          ),
                          onSelected: (_) => setState(() => _filter = c),
                        ),
                      ),
                  ]),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: list.isEmpty
                      ? Center(
                          child: Text(
                            'nothing here yet',
                            style: candy(18, weight: FontWeight.w600),
                          ),
                        )
                      : ListView(children: [
                          for (final e in list)
                            Dismissible(
                              key: ValueKey(e.id),
                              direction: DismissDirection.endToStart,
                              background: Container(
                                color: Colors.red,
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                child: const Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                ),
                              ),
                              onDismissed: (_) =>
                                  widget.controller.delete(e.id),
                              child: ExpenseRow(
                                expense: e,
                                onEdit: widget.onEdit,
                              ),
                            ),
                        ]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
