### Personal Finance Dashboard

![alt text](<personal finance.png>)

A cross‑platform Flutter app to track income and expenses, visualize spending by category, and get a monthly overview — all local, offline-first.

---

### Features

- **Dashboard overview**: Monthly totals for income, expenses, and net balance; quick recent transactions; expense pie chart.
- **Month navigation**: Jump between months with previous/next controls; pull-to-refresh to recalc summaries.
- **Transactions**: View all transactions for the selected month.
- **Add transaction**: Record income or expense with amount, description, category, and date.
- **Categories**: Built-in defaults (Food, Education, Rent, etc.) plus support for custom categories.
- **Modern dark theme**: Polished UI using Material 3 and `GetX` navigation.

---

### Tech stack

- **Flutter** (Material 3)
- **Dart** (SDK constraint in `pubspec.yaml`)
- **State management**: `getx`
- **Local database**: `sqflite` with `path`
- **Charts**: `fl_chart`
- **Formatting**: `intl`

---

### Screenshots

Add screenshots under `screenshots/` and reference them here.

```md
![Dashboard](screenshots/dashboard.png)
![Add Transaction](screenshots/add_transaction.png)
```

---

### Getting started

- **Prerequisites**:

  - Flutter SDK installed and on PATH
  - A target device or emulator (Android/iOS/Web/Desktop)

- **Setup**:

  1. Clone the repo
  2. Open the project
  3. Install dependencies:
     ```bash
     flutter pub get
     ```

- **Run**:

  - Mobile/Desktop:
    ```bash
    flutter run
    ```
  - Web:
    ```bash
    flutter run -d chrome
    ```

- **Build**:
  - Android APK:
    ```bash
    flutter build apk --release
    ```
  - Web:
    ```bash
    flutter build web
    ```
  - Windows (example):
    ```bash
    flutter build windows
    ```

---

### Project structure (high-level)

```text
lib/
  main.dart                      # App entry, theme, splash, GetX navigation
  database/
    database_helper.dart         # sqflite initialization and table creation
  model/
    transaction_model.dart       # Transaction entity
    category_model.dart          # Category entity
  nav/
    bottom_navigation_bar.dart   # 4-tab navigation: Dashboard, Transactions, Add, Categories
  screens/
    Dashboard/
      controller/dashboard_controller.dart
      view/dashboard_screen.dart
    transactionList/
      controller/transaction_list_screen_controller.dart
      view/transaction_list_screen.dart
    add_transaction/
      controller/add_transaction_controller.dart
      DBHelper/add_transaction_dbhelper.dart
      view/add_transaction_screen.dart
    categories/
      controller/category_controller.dart
      DBHelper/categories_dbhelper.dart
      view/categories_screen.dart
```

---

### Data storage

Local SQLite database (`sqflite`), created at first run.

Tables:

```sql
-- transactions
id INTEGER PRIMARY KEY AUTOINCREMENT,
amount REAL NOT NULL,
description TEXT NOT NULL,
category TEXT NOT NULL,
date TEXT NOT NULL,           -- ISO-8601 string
isIncome INTEGER NOT NULL     -- 1 = income, 0 = expense

-- categories
name TEXT PRIMARY KEY,
isCustom INTEGER NOT NULL     -- 0 = default, 1 = user-defined
```

Seeded default categories include: Food, Education, Shopping, Entertainment, Healthcare, Transport, Salary, Rent, Utilities, Other.

---

### Architecture notes

- **GetX** for navigation and reactive state (e.g., monthly summaries, charts, and lists).
- **DB helpers** encapsulate SQLite reads/writes per feature.
- **Models** are simple JSON mappers used across DB and UI layers.

---

### Configuration

- Currency symbol currently displayed as `₹` in UI. Adjust labels/formatting as needed for your locale.
- Initial categories are auto-inserted on first DB creation.

---

### Testing

Run widget tests:

```bash
flutter test
```

---

### Roadmap ideas

- **Budgets**: monthly category budgets and alerts
- **Exports**: CSV/Excel export of transactions
- **Recurring transactions**: auto-generate monthly incomes/expenses
- **Backup/restore**: local or cloud options

---

### Acknowledgements

- [`get`](https://pub.dev/packages/get)
- [`sqflite`](https://pub.dev/packages/sqflite)
- [`fl_chart`](https://pub.dev/packages/fl_chart)
- [`intl`](https://pub.dev/packages/intl)
