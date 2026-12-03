import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/candy_widgets.dart';
import '../../../budget/presentation/controllers/budget_controller.dart';
import '../../../expenses/domain/entities/expense.dart';
import '../../../expenses/presentation/controllers/expenses_controller.dart';
import '../controllers/onboarding_controller.dart';

/// First-launch onboarding: 4 concrete screens, no generic copy.
/// Page 4 sets the budget and an optional first expense, then
/// marks onboarding done through the controller.
class OnboardingPage extends StatefulWidget {
  final BudgetController budgetController;
  final ExpensesController expensesController;
  final OnboardingController onboardingController;

  const OnboardingPage({
    super.key,
    required this.budgetController,
    required this.expensesController,
    required this.onboardingController,
  });

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _page = PageController();
  int _idx = 0;
  final _budgetCtl = TextEditingController(
    text: AppConstants.defaultBudget.toStringAsFixed(0),
  );
  final _firstTitle = TextEditingController();
  final _firstAmount = TextEditingController();

  Future<void> _finish() async {
    final b = double.tryParse(_budgetCtl.text);
    if (b != null && b > 0) {
      await widget.budgetController.set(b);
    }
    if (_firstTitle.text.trim().isNotEmpty) {
      final a = double.tryParse(_firstAmount.text) ?? 0;
      if (a > 0) {
        await widget.expensesController.add(Expense(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _firstTitle.text.trim(),
          amount: a,
          date: DateTime.now(),
          category: AppConstants.defaultCategory,
          note: '',
        ));
      }
    }
    await widget.onboardingController.complete();
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[_page1(), _page2(), _page3(), _page4()];
    return Scaffold(
      body: Column(children: [
        Expanded(
          child: PageView(
            controller: _page,
            onPageChanged: (i) => setState(() => _idx = i),
            children: pages,
          ),
        ),
        Container(
          color: _idx == 0
              ? AppColors.bubblegum
              : _idx == 1
                  ? AppColors.cobalt
                  : _idx == 2
                      ? AppColors.lime
                      : AppColors.tangerine,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Row(children: [
            if (_idx > 0)
              TextButton(
                onPressed: () => _page.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                ),
                child: Text(
                  'back',
                  style: candy(
                    16,
                    color: _idx == 1 ? Colors.white : AppColors.ink,
                  ),
                ),
              ),
            const Spacer(),
            Row(
              children: List.generate(
                4,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _idx == i ? 22 : 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: _idx == i
                        ? AppColors.ink
                        : (_idx == 1 ? Colors.white70 : Colors.black26),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
            const Spacer(),
            _idx == 3
                ? candyButton('start', Colors.white, _finish)
                : TextButton(
                    onPressed: () => _page.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    ),
                    child: Text(
                      'next',
                      style: candy(
                        16,
                        color: _idx == 1 ? Colors.white : AppColors.ink,
                      ),
                    ),
                  ),
            if (_idx < 3) const SizedBox(width: 8),
            if (_idx < 3)
              TextButton(
                onPressed: _finish,
                child: Text(
                  'skip',
                  style: candy(
                    16,
                    color: _idx == 1 ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
          ]),
        ),
      ]),
    );
  }

  Widget _wrap(Color bg, Widget child) => Container(
        color: bg,
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 72, 24, 24),
        child: child,
      );

  Widget _page1() => _wrap(
        AppColors.bubblegum,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('log it in', style: candy(52)),
          const SizedBox(height: 8),
          Row(children: [
            pillWord('two', AppColors.lime),
            const SizedBox(width: 10),
            Text('taps', style: candy(52)),
          ]),
          const SizedBox(height: 20),
          Text(
            'Tap +, type what you bought and the amount. That is the whole flow — no accounts, no sync, no setup forms.',
            style: candy(18, weight: FontWeight.w600, height: 1.3),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.ink, width: 3),
              boxShadow: const [
                BoxShadow(color: AppColors.ink, offset: Offset(6, 6)),
              ],
            ),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.lime,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.ink, width: 3),
                ),
                child: const Icon(
                  Icons.local_cafe,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('iced coffee', style: candy(20)),
                    Text(
                      'food & drink · today',
                      style: candy(
                        14,
                        weight: FontWeight.w600,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Text('\$4.50', style: candy(22)),
            ]),
          ),
        ]),
      );

  Widget _page2() => _wrap(
        AppColors.cobalt,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('see it by', style: candy(52, color: Colors.white)),
          const SizedBox(height: 8),
          Row(children: [
            pillWord('category', AppColors.tangerine, fg: AppColors.ink),
            const SizedBox(width: 10),
          ]),
          const SizedBox(height: 20),
          Text(
            'Your month is grouped by category, with a bar for each one. You will see where the money actually went, not just the total.',
            style: candy(
              18,
              color: Colors.white,
              weight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.ink, width: 3),
              boxShadow: const [
                BoxShadow(color: AppColors.ink, offset: Offset(6, 6)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('monthly budget', style: candy(18)),
                Text(
                  '\$500 / month · \$318 left',
                  style: candy(
                    16,
                    weight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 12),
                _bar('food & drink', 0.62, AppColors.bubblegum),
                _bar('transport', 0.34, AppColors.cobalt),
                _bar('shopping', 0.22, AppColors.tangerine),
              ],
            ),
          ),
        ]),
      );

  Widget _bar(String label, double v, Color c) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(children: [
          SizedBox(
            width: 96,
            child: Text(label, style: candy(13, weight: FontWeight.w700)),
          ),
          Expanded(
            child: Container(
              height: 14,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.ink, width: 2),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: v,
                child: Container(
                  decoration: BoxDecoration(
                    color: c,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
          ),
        ]),
      );

  Widget _page3() => _wrap(
        AppColors.lime,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('stays on', style: candy(52)),
          const SizedBox(height: 8),
          Row(children: [
            Text('your', style: candy(52)),
            const SizedBox(width: 10),
            pillWord('phone', AppColors.bubblegum),
          ]),
          const SizedBox(height: 20),
          Text(
            'Everything is saved on this phone only. No account, no cloud. When you want a copy, export a JSON or CSV file and share it yourself — to Drive, email, anywhere.',
            style: candy(18, weight: FontWeight.w600, height: 1.3),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.ink, width: 3),
              boxShadow: const [
                BoxShadow(color: AppColors.ink, offset: Offset(6, 6)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('expenses-backup.json', style: candy(18)),
                Text(
                  'export · share · import',
                  style: candy(
                    15,
                    weight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 10),
                Row(children: [
                  _chip('export json'),
                  const SizedBox(width: 8),
                  _chip('export csv'),
                  const SizedBox(width: 8),
                  _chip('share'),
                ]),
              ],
            ),
          ),
        ]),
      );

  Widget _chip(String t) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.lime,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.ink, width: 2),
        ),
        child: Text(t, style: candy(13, weight: FontWeight.w700)),
      );

  Widget _page4() => _wrap(
        AppColors.tangerine,
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('set it and', style: candy(52)),
              const SizedBox(height: 8),
              Row(children: [
                pillWord('start', Colors.white),
                const SizedBox(width: 10),
              ]),
              const SizedBox(height: 20),
              Text(
                'Pick a monthly budget. Add your first expense if you have one handy. Then start — you can change both later.',
                style: candy(18, weight: FontWeight.w600, height: 1.3),
              ),
              const SizedBox(height: 24),
              Text(
                'monthly budget (\$)',
                style: candy(15, weight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              candyField(
                controller: _budgetCtl,
                hint: '500',
                keyboard: TextInputType.number,
              ),
              const SizedBox(height: 16),
              Text(
                'first expense — optional',
                style: candy(15, weight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              candyField(controller: _firstTitle, hint: 'e.g. iced coffee'),
              const SizedBox(height: 10),
              candyField(
                controller: _firstAmount,
                hint: 'amount, e.g. 4.50',
                keyboard: TextInputType.number,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      );
}
