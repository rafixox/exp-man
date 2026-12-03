import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../domain/entities/expense.dart';

/// Custom Candy Pop calendar picker — ink borders, hard shadow,
/// cobalt selected day, lime today, orange dot on days with expenses.
/// Month and year are Flutter-rendered dropdown pills, never the
/// native OS picker or menus.
class CandyCalendarPicker extends StatefulWidget {
  final DateTime initial;
  final List<Expense> expenses;

  const CandyCalendarPicker({
    super.key,
    required this.initial,
    required this.expenses,
  });

  @override
  State<CandyCalendarPicker> createState() => _CandyCalendarPickerState();
}

class _CandyCalendarPickerState extends State<CandyCalendarPicker> {
  late DateTime _view;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    _view = DateTime(widget.initial.year, widget.initial.month);
    _selected = widget.initial;
  }

  void _shift(int months) =>
      setState(() => _view = DateTime(_view.year, _view.month + months));

  @override
  Widget build(BuildContext context) {
    final first = DateTime(_view.year, _view.month, 1);
    final startOffset = first.weekday % 7; // Sunday start
    final daysInMonth = DateTime(_view.year, _view.month + 1, 0).day;
    final today = DateTime.now();
    final hasExpense =
        widget.expenses.map((e) => dayKey(e.date)).toSet();
    const months = [
      'january', 'february', 'march', 'april', 'may', 'june',
      'july', 'august', 'september', 'october', 'november', 'december',
    ];
    final years = List<int>.generate(31, (i) => 2021 + i);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: AppColors.ink, width: 3)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 48,
          height: 6,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(height: 14),
        Row(children: [
          _roundBtn(Icons.chevron_left, () => _shift(-1)),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.yellow,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.ink, width: 3),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _view.month,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down, color: AppColors.ink),
                  style: candy(18),
                  dropdownColor: Colors.white,
                  items: List.generate(
                    12,
                    (i) => DropdownMenuItem(
                      value: i + 1,
                      child: Text(months[i], style: candy(17)),
                    ),
                  ),
                  onChanged: (m) {
                    if (m != null) {
                      setState(() => _view = DateTime(_view.year, m));
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 104,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.ink, width: 3),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _view.year,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down, color: AppColors.ink),
                  style: candy(18),
                  dropdownColor: Colors.white,
                  items: years
                      .map((y) => DropdownMenuItem(
                            value: y,
                            child: Text('$y', style: candy(17)),
                          ))
                      .toList(),
                  onChanged: (y) {
                    if (y != null) {
                      setState(() => _view = DateTime(y, _view.month));
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _roundBtn(Icons.chevron_right, () => _shift(1), dark: true),
        ]),
        const SizedBox(height: 14),
        Text('${months[_view.month - 1]} ', style: candy(22)),
        const SizedBox(height: 4),
        Row(children: [
          for (final d in ['S', 'M', 'T', 'W', 'T', 'F', 'S'])
            Expanded(
              child: Center(
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: d == 'S'
                        ? AppColors.bubblegum
                        : const Color(0xFFEDE7F6),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.ink, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Text(d, style: candy(16)),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemCount: 42,
          itemBuilder: (_, i) {
            final dayNum = i - startOffset + 1;
            if (dayNum < 1 || dayNum > daysInMonth) {
              return const SizedBox.shrink();
            }
            final date = DateTime(_view.year, _view.month, dayNum);
            final isSel = dayKey(date) == dayKey(_selected);
            final isToday = dayKey(date) == dayKey(today);
            final dot = hasExpense.contains(dayKey(date));
            return InkWell(
              onTap: () => setState(() => _selected = date),
              child: Container(
                decoration: BoxDecoration(
                  color: isSel
                      ? AppColors.cobalt
                      : isToday
                          ? AppColors.lime
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  border: isToday && !isSel
                      ? Border.all(color: AppColors.ink, width: 2)
                      : null,
                  boxShadow: isSel
                      ? const [
                          BoxShadow(
                            color: AppColors.ink,
                            offset: Offset(3, 3),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$dayNum',
                      style: candy(
                        17,
                        color: isSel ? Colors.white : AppColors.ink,
                      ),
                    ),
                    if (dot)
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: isSel
                              ? AppColors.yellow
                              : AppColors.tangerine,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        Row(children: [
          TextButton(
            onPressed: () => setState(() {
              _selected = DateTime.now();
              _view = DateTime(today.year, today.month);
            }),
            child: Text('today', style: candy(16, color: AppColors.cobalt)),
          ),
          TextButton(
            onPressed: () => setState(() {
              final y = DateTime.now().subtract(const Duration(days: 1));
              _selected = y;
              _view = DateTime(y.year, y.month);
            }),
            child: Text('yesterday', style: candy(16, color: AppColors.cobalt)),
          ),
          const Spacer(),
          candyButton(
            'done',
            AppColors.cobalt,
            () => Navigator.pop(context, _selected),
            fg: Colors.white,
          ),
        ]),
        const SizedBox(height: 6),
        Text(
          'orange dot = you logged something that day',
          style: candy(
            13,
            weight: FontWeight.w600,
            color: Colors.grey.shade600,
          ),
        ),
      ]),
    );
  }

  Widget _roundBtn(IconData icon, VoidCallback onTap, {bool dark = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: dark ? AppColors.ink : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.ink, width: 3),
        ),
        child: Icon(
          icon,
          color: dark ? Colors.white : AppColors.ink,
          size: 28,
        ),
      ),
    );
  }
}
