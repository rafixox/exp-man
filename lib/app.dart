import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_colors.dart';
import 'core/providers/app_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/expenses/presentation/pages/main_screen.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';
import 'features/onboarding/providers/onboarding_providers.dart';

class ExpenseApp extends ConsumerWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final init = ref.watch(initializationProvider);

    return MaterialApp(
      title: 'Expense Manager',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: init.when(
        data: (_) {
          final done = ref.watch(onboardingProvider);
          return done ? const MainScreen() : const OnboardingPage();
        },
        loading: () => const Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: AppColors.cobalt),
          ),
        ),
        error: (error, _) => Scaffold(
          body: Center(
            child: Text('Something went wrong: $error'),
          ),
        ),
      ),
    );
  }
}
