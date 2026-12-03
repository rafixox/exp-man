import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../domain/entities/expense.dart';
import '../widgets/candy_calendar_picker.dart';
import '../widgets/category_colors.dart';

/// Add / edit an expense: name, amount, date (custom calendar),
/// category chips, optional note.
class AddExpensePage extends StatefulWidget {
  final Expense? existing;
  final List<Expense> expenses;

  const AddExpensePage({super.key, this.existing, required this.expenses});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  late final TextEditingController _title;
  late final TextEditingController _amount;
  late final TextEditingController _note;
  late DateTime _date;
  late String _category;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.existing?.title ?? '');
    _amount = TextEditingController(
      text: widget.existing == null
          ? ''
          : widget.existing!.amount.toStringAsFixed(2),
    );
    _note = TextEditingController(text: widget.existing?.note ?? '');
    _date = widget.existing?.date ?? DateTime.now();
    _category = widget.existing?.category ?? AppConstants.defaultCategory;
  }

  Future<void> _pickDate() async {
    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CandyCalendarPicker(
        initial: _date,
        expenses: widget.expenses,
      ),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    final amount = double.tryParse(_amount.text);
    if (_title.text.trim().isEmpty || amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Add a name and an amount over 0.',
            style: candy(15, color: Colors.white),
          ),
        ),
      );
      return;
    }
    Navigator.pop(
      context,
      Expense(
        id: widget.existing?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        amount: amount,
        date: _date,
        category: _category,
        note: _note.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isToday = dayKey(_date) == dayKey(DateTime.now());
    return Scaffold(
      backgroundColor: AppColors.lime,
      appBar: AppBar(
        backgroundColor: AppColors.lime,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
        title: Text(
          widget.existing == null ? 'log it' : 'edit it',
          style: candy(28),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('what did you buy?', style: candy(15, weight: FontWeight.w700)),
            const SizedBox(height: 8),
            candyField(controller: _title, hint: 'e.g. iced coffee'),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('amount \$', style: candy(15, weight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    candyField(
                      controller: _amount,
                      hint: '0.00',
                      keyboard: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('date', style: candy(15, weight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: _pickDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.ink,
                            width: 3,
                          ),
                        ),
                        child: Row(children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(shortDate(_date), style: candy(16)),
                                Text(
                                  isToday
                                      ? 'today — tap to change'
                                      : 'tap to change',
                                  style: candy(
                                    11,
                                    weight: FontWeight.w700,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.lime,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: AppColors.ink,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.calendar_today,
                              size: 18,
                              color: AppColors.ink,
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
            ]),
            const SizedBox(height: 16),
            Text('category', style: candy(15, weight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in AppConstants.categories)
                  ChoiceChip(
                    label: Text(
                      c,
                      style: candy(
                        14,
                        weight: FontWeight.w700,
                        color: _category == c
                            ? Colors.white
                            : AppColors.ink,
                      ),
                    ),
                    selected: _category == c,
                    selectedColor:
                        categoryColor(c) == AppColors.yellow
                            ? AppColors.tangerine
                            : categoryColor(c),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppColors.ink, width: 2),
                    onSelected: (_) => setState(() => _category = c),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text('note (optional)', style: candy(15, weight: FontWeight.w700)),
            const SizedBox(height: 8),
            candyField(controller: _note, hint: 'split with maya + riyan'),
            if (widget.existing != null) ...[
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Delete it from the receipts list — swipe left on it.',
                        style: candy(15, color: Colors.white),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.info_outline, color: AppColors.ink),
                label: Text(
                  'to delete, swipe left on receipts',
                  style: candy(14, weight: FontWeight.w700),
                ),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: candyButton(
                widget.existing == null ? 'save expense' : 'save changes',
                AppColors.ink,
                _save,
                fg: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
