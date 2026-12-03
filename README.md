# Expense Manager — Clean Architecture

Flutter expense tracker in the Candy Pop Social style. All data is stored
locally on the phone (SharedPreferences). No server, no cloud, no Drive
integration in code — the user shares exported JSON/CSV files himself.

## Folder structure

```
lib/
├── main.dart                  # Composition root: wires everything, runs the app
├── app.dart                   # ExpenseApp: loading gate, onboarding vs main screen
├── core/                      # Shared, feature-independent code
│   ├── constants/
│   │   ├── app_colors.dart    # Candy Pop palette (bubblegum, cobalt, lime, ...)
│   │   └── app_constants.dart # Categories, storage keys, defaults
│   ├── error/failures.dart    # Failure types (CacheFailure, ImportFailure)
│   ├── theme/app_theme.dart   # candy() typography, ThemeData, input decoration
│   ├── utils/formatters.dart  # money(), dayKey(), date formats
│   └── widgets/candy_widgets.dart  # pillWord, candyButton, candyField
└── features/                  # One folder per feature, each split in 3 layers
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
    │   └── presentation/      # UI — depends only on domain use cases
    │       ├── controllers/expenses_controller.dart   # ChangeNotifier
    │       ├── pages/         # main_screen, home_page, receipts_page,
    │       │                  # add_expense_page
    │       └── widgets/       # expense_row, budget_card,
    │                          # category_breakdown, candy_calendar_picker,
    │                          # category_colors
    ├── budget/                # Monthly budget (repo, use cases, controller,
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
- **Presentation** talks to use cases through controllers
  (`ChangeNotifier`). It never touches a data source directly.
- **Dependencies point inward**: presentation → domain ← data.
  `main.dart` is the only place that constructs implementations.

## Build

```sh
flutter pub get
flutter analyze
flutter build apk --release
```
