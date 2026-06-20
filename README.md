# Finance Companion — Flutter App

A working Flutter implementation of the "Modern Fintech Core" Stitch UI/UX
export: Home Dashboard, Monthly Analytics (Budget tab), Add Transaction
(with numeric keypad), Transaction Success, Goals list, and Add New Goal.

This isn't just static screens — adding a transaction or a goal actually
updates a shared app state (via `provider`), so the dashboard balance,
"Expenses today," the analytics charts, and the goals list all react live.

## Project structure

```
lib/
  theme/            Colors, type scale, ThemeData — copied 1:1 from DESIGN.md
  models/           AppTransaction, SavingsGoal, Category metadata
  providers/        FinanceProvider — single source of truth (ChangeNotifier)
  widgets/          RootShell (bottom nav + FAB), SoftCard, CategoryIconBadge
  screens/
    home/           Home Dashboard
    analytics/      Monthly Analytics (line chart + donut chart via fl_chart)
    transaction/    Add Transaction (custom keypad) + Transaction Success
    goals/          Goals list + Add New Goal
    profile/        Simple profile screen (added for nav completeness)
```

## Run it

1. Install the Flutter SDK (3.19+) if you haven't: https://docs.flutter.dev/get-started/install
2. From this folder:
   ```bash
   flutter pub get
   flutter run
   ```
   Pick any connected device/emulator, or run `flutter run -d chrome` to try it in a browser.

## Notes & decisions

- **Currency**: the source mockups show Philippine peso (₱) on most
  screens but USD ($) on the analytics screen — I standardized on ₱
  everywhere for consistency. Swap the symbol in `lib/utils/money.dart`
  if you'd rather use USD or another currency.
- **Font**: DESIGN.md specifies "Geist." Geist isn't bundled with
  Flutter or available via `google_fonts`, so `lib/theme/app_text.dart`
  substitutes Google Fonts' **Inter** (a very close geometric sibling).
  To use real Geist: download the `.ttf` files, drop them in
  `assets/fonts/`, register them in `pubspec.yaml`, and swap
  `GoogleFonts.inter(...)` for `TextStyle(fontFamily: 'Geist', ...)`
  in `app_text.dart`.
- **Bottom navigation**: the source mockups were inconsistent across
  screens (4 tabs + FAB on Home, 5 tabs with no FAB on Analytics). I
  unified this into one pattern used everywhere: **Home · Budget · (+) ·
  Goals · Profile**, matching the 5-tab layout described in DESIGN.md's
  "Bottom Navigation" component spec.
- **`budget_tracking/screen.png`** in the original export was a corrupt
  0-byte placeholder with no `code.html`, so there was no real design to
  port. I treated **Monthly Analytics** as the "Budget" tab content,
  since that screen's own mockup already shows "Budget" highlighted in
  its nav bar.
- **State**: `FinanceProvider` seeds a few sample transactions and one
  sample goal (mirroring the amounts shown in the mockups) so the app
  isn't empty on first launch. Everything you add through the UI is
  layered on top of that seed data, in memory only (no persistence yet
  — a natural next step would be `shared_preferences` or `sqflite`/
  `drift` for a real backing store).

## Possible next steps

- Persist data locally (sqflite/drift or just shared_preferences for a v1).
- Wire `transactions` and `goals` to a backend instead of in-memory state.
- Build out the "Debt" concept referenced in DESIGN.md if you want a 6th
  surface beyond what was in the export.
- Add empty/loading states and form validation messages where I kept it minimal.
