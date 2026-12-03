import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

/// Flat colour per category, from the Candy Pop palette.
Color categoryColor(String category) {
  switch (category) {
    case 'food & drink':
      return AppColors.bubblegum;
    case 'transport':
      return AppColors.cobalt;
    case 'shopping':
      return AppColors.tangerine;
    case 'bills':
      return AppColors.yellow;
    case 'fun':
      return AppColors.purple;
    case 'health':
      return AppColors.teal;
    default:
      return Colors.grey.shade400;
  }
}
