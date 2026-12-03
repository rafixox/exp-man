import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../theme/app_theme.dart';

/// The contrasting pill word from the Candy Pop spec: ink outline,
/// hard offset shadow, one word per headline.
Widget pillWord(String word, Color bg, {Color fg = AppColors.ink}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: AppColors.ink, width: 4),
      boxShadow: const [
        BoxShadow(color: AppColors.ink, offset: Offset(5, 5)),
      ],
    ),
    child: Text(word.toLowerCase(), style: candy(34, color: fg)),
  );
}

Widget candyButton(
  String label,
  Color bg,
  VoidCallback onTap, {
  Color fg = AppColors.ink,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.ink, width: 3),
        boxShadow: const [
          BoxShadow(color: AppColors.ink, offset: Offset(4, 4)),
        ],
      ),
      child: Text(label.toLowerCase(), style: candy(18, color: fg)),
    ),
  );
}

Widget candyField({
  required TextEditingController controller,
  String hint = '',
  TextInputType keyboard = TextInputType.text,
  int maxLines = 1,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboard,
    maxLines: maxLines,
    style: candy(18, weight: FontWeight.w600),
    decoration: candyInputDecoration(hint: hint),
  );
}
