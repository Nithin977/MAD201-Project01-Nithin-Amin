<<<<<<< HEAD
# MAD201-Project01-Nithin-Amin
Students will build a Smart Budget Tracker Lite app that lets users record income and expenses, view totals, and store locally
=======
# Smart Budget Tracker Lite
**Course:** F2025 MAD201-01 Cross Platform Mobile Apps (Flutter)  
**Project 1**  
**Student:** Nithin Amin (A00194432)

A lightweight multi-screen Flutter app to track income and expenses with local SQLite storage, SharedPreferences for settings, and a simple HTTP API call in Settings (USD → CAD). Built using only widgets covered in class.

## Features
- Add / edit / delete transactions (income/expense) with categories and date
- Dashboard totals & current balance
- Transactions list with colored type (green income, red expense)
- Reports summary by category and by month (text only)
- Settings to toggle theme and choose currency (saved to SharedPreferences)
- Simple API call to show USD→CAD conversion rate

## Screens
- Splash / Welcome
- Home Dashboard
- Add Transaction
- Transactions List
- Reports & Summary
- Settings

## Getting Started
1. Create a new Flutter project:
   ```bash
   flutter create smart_budget_tracker_lite
   ```
2. Replace the `lib/` folder with the one from this zip.
3. Update `pubspec.yaml` with the dependencies below, then run:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Dependencies (pubspec.yaml)
```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.3+1
  path: ^1.9.0
  path_provider: ^2.1.4
  shared_preferences: ^2.3.2
  http: ^1.2.2
  intl: ^0.19.0
```

## GitHub Workflow (what to include)
- At least **5 meaningful commits**
- At least **3 Pull Requests** (PRs), e.g.:
  - `feat: add DBHelper and models`
  - `feat: implement Add Transaction and Transactions List`
  - `feat: add Reports and Settings (prefs + API)`
- A clear **README.md** (this file)

## Suggested Branch & PR Plan
- `feature-db-and-models` → PR 1
- `feature-transactions-ui` → PR 2
- `feature-reports-settings` → PR 3

## Documentation
- Header comments in each Dart file with course, name, ID, and a short description
- DartDoc (`///`) for classes and public methods
- Inline comments for tricky logic

## SQLite Table
`transactions(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, amount REAL, type TEXT, category TEXT, date TEXT)`

## Notes
- Use only taught widgets: `Text, Container, Column, Row, Card, ListView, ListTile, Image, Icon, ElevatedButton, TextField, DropdownButton, SizedBox`
- State management: `setState`
- Navigation: `Navigator.push`, `Navigator.pop`

---
Made for grading rubric alignment: Functionality, Code Quality, UI/UX, GitHub Workflow, Documentation.
>>>>>>> a8fd0d5 (chore: initial project setup for Smart Budget Tracker Lite)
