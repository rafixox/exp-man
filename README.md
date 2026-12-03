# Expense Manager — Clean Architecture

Flutter expense tracker in the Candy Pop Social style. All data is stored
locally on the phone (SharedPreferences). No server, no cloud, no Drive
integration in code — the user shares exported JSON/CSV files himself.

State is managed with Riverpod: each feature exposes its repositories,
use cases and state through providers, and pages are Consumer widgets.

## Folder structure

```
lib/
├── main.dart                  # ProviderScope with the SharedPreferences override
├── app.dart                   # ExpenseApp: watches the init provider, then
│                              # onboarding or the main screen
├── core/                      # Shared, feature-independent code
│   ├── constants/
│   │   ├── app_colors.dart    # Candy Pop palette (bubblegum, cobalt, lime, ...)
│   │   └── app_constants.dart # Categories, storage keys, defaults
│   ├── error/failures.dart    # Failure types (CacheFailure, ImportFailure)
│   ├── providers/
│   │   ├── core_providers.dart  # SharedPreferences provider
│   │   └── app_providers.dart   # Initialization provider
│   ├── theme/app_theme.dart   # candy() typography, ThemeData, input decoration
│   ├── utils/formatters.dart  # money(), dayKey(), date formats
│   └── widgets/candy_widgets.dart  # pillWord, candyButton, candyField
└── features/                  # One folder per feature
    ├── expenses/              # Expenses: list, add/edit, home, receipts
    │   ├── domain/            # Pure Dart — no Flutter, no storage
    │   │   ├── entities/expense.dart
    │   │   ├── repositories/expense_repository.dart   # Contract only
    │   │   └── usecases/      # One file per use case
    │   │       ├── get_expenses.dart, add_expense.dart,
    │   │       ├── update_expense.dart, delete_expense.dart,
    │   │       ├── clear_expenses.dart, get_month_summary.dart
    │   ├── data/              # Implements the domain contracts
    │   │   ├── models/expense_model.dart              # Entity + JSON
    │   │   ├── datasources/expense_local_datasource.dart  # SharedPreferences
    │   │   └── repositories/expense_repository_impl.dart
    │   ├── providers/expense_providers.dart  # Repository, use-case and
    │   │                               # Notifier providers, plus the
    │   │                               # current-month summary provider
    │   └── presentation/      # Consumer widgets — read state through
    │       ├── pages/         # main_screen, home_page, receipts_page,
    │       │                  # add_expense_page
    │       └── widgets/       # expense_row, budget_card,
    │                          # category_breakdown, candy_calendar_picker,
    │                          # category_colors
    ├── budget/                # Monthly budget (repo, use cases, Notifier,
    │                          # change-budget dialog)
    ├── onboarding/            # First-launch 4-screen flow
    └── data_management/       # Your Data: export / share / import
        ├── domain/repositories/backup_repository.dart
        ├── data/repositories/backup_repository_impl.dart
        └── presentation/pages/data_page.dart
```

## Rules

- **Domain** never imports Flutter (`material.dart`) or any package.
  Entities, repository contracts and use cases are pure Dart.
- **Data** implements domain contracts. Only data knows about
  SharedPreferences, JSON, `file_picker` and `share_plus`.
- **Presentation** reads state through Riverpod providers and calls
  Notifier methods for changes. It never touches a data source directly.
- **Providers** are the wiring layer: a feature's `providers/` file
  builds its repositories and use cases from `SharedPreferences` and
  exposes them, plus the feature's `NotifierProvider`.
- **Dependencies point inward**: presentation → domain ← data.
  `main.dart` only overrides `SharedPreferences` and runs the app.

## Build

```sh
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
