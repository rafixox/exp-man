import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/candy_widgets.dart';

/// Shared "monthly budget" dialog used by Home and Your Data.
Future<double?> showChangeBudgetDialog(
  BuildContext context,
  double currentBudget,
) async {
  final controller =
      TextEditingController(text: currentBudget.toStringAsFixed(0));
  final value = await showDialog<double>(
    context: context,
    builder: (c) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.ink, width: 3),
      ),
      title: Text('monthly budget', style: candy(22)),
      content: candyField(
        controller: controller,
        hint: '500',
        keyboard: TextInputType.number,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text('cancel', style: candy(16)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(c, double.tryParse(controller.text)),
          child: Text('save', style: candy(16, color: AppColors.cobalt)),
        ),
      ],
    ),
  );
  if (value != null && value > 0) return value;
  return null;
}
