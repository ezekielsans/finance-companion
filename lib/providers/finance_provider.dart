import 'package:flutter/foundation.dart';
import '../models/category.dart';
import '../models/goal.dart';
import '../models/transaction.dart';

class FinanceProvider extends ChangeNotifier {
  final String userName = 'Alex';
  double monthlyIncomeTotal = 5240.00;
  double dailyBudgetLimit = 1500;
  double foodBudgetLimit = 8000;

  final List<AppTransaction> _transactions = [];
  final List<SavingsGoal> _goals = [];

  /// Holds the transaction that was just saved, so the success screen
  /// can read it without re-plumbing arguments through routes.
  AppTransaction? lastSavedTransaction;

  FinanceProvider() {
    _seed();
  }

  List<AppTransaction> get transactions =>
      List.unmodifiable(_transactions.reversed);
  List<SavingsGoal> get goals => List.unmodifiable(_goals);

  double get totalBalance =>
      _transactions.fold(0.0, (sum, t) => sum + (t.type == TxType.income ? t.amount : -t.amount));

  double get totalIncomeAllTime => _transactions
      .where((t) => t.type == TxType.income)
      .fold(0.0, (s, t) => s + t.amount);

  double get totalExpenseAllTime => _transactions
      .where((t) => t.type == TxType.expense)
      .fold(0.0, (s, t) => s + t.amount);

  double get expensesToday {
    final now = DateTime.now();
    return _transactions
        .where((t) =>
            t.type == TxType.expense &&
            t.date.year == now.year &&
            t.date.month == now.month &&
            t.date.day == now.day)
        .fold(0.0, (s, t) => s + t.amount);
  }

  double get foodSpendThisMonth {
    final now = DateTime.now();
    return _transactions
        .where((t) =>
            t.type == TxType.expense &&
            t.category == TxCategory.food &&
            t.date.year == now.year &&
            t.date.month == now.month)
        .fold(0.0, (s, t) => s + t.amount);
  }

  double get primaryGoalProgress => _goals.isEmpty ? 0 : _goals.first.progress;

  /// Spend per category for the current month, used by the analytics donut.
  Map<TxCategory, double> get categoryBreakdownThisMonth {
    final now = DateTime.now();
    final Map<TxCategory, double> map = {};
    for (final t in _transactions) {
      if (t.type != TxType.expense) continue;
      if (t.date.year != now.year || t.date.month != now.month) continue;
      map.update(t.category, (v) => v + t.amount, ifAbsent: () => t.amount);
    }
    return map;
  }

  /// Weekly spend buckets (W1..W4) for the current month, for the trend chart.
  List<double> get weeklySpendTrend {
    final now = DateTime.now();
    final buckets = List<double>.filled(4, 0);
    for (final t in _transactions) {
      if (t.type != TxType.expense) continue;
      if (t.date.year != now.year || t.date.month != now.month) continue;
      final weekIndex = ((t.date.day - 1) / 7).floor().clamp(0, 3);
      buckets[weekIndex] += t.amount;
    }
    return buckets;
  }

  void addTransaction(AppTransaction tx) {
    _transactions.add(tx);
    lastSavedTransaction = tx;
    notifyListeners();
  }

  void addGoal(SavingsGoal goal) {
    _goals.add(goal);
    notifyListeners();
  }

  void _seed() {
    final now = DateTime.now();
    _transactions.addAll([
      AppTransaction(
        id: 'seed1',
        type: TxType.income,
        category: TxCategory.income,
        amount: 50000,
        date: DateTime(now.year, now.month, 1),
        note: 'Salary',
      ),
      AppTransaction(
        id: 'seed2',
        type: TxType.expense,
        category: TxCategory.food,
        amount: 180,
        date: now,
        note: 'Starbucks',
        paymentMethod: 'Card',
      ),
      AppTransaction(
        id: 'seed3',
        type: TxType.expense,
        category: TxCategory.shopping,
        amount: 1200,
        date: now.subtract(const Duration(days: 1)),
        note: 'Grocery',
        paymentMethod: 'Cash',
      ),
      AppTransaction(
        id: 'seed4',
        type: TxType.expense,
        category: TxCategory.health,
        amount: 2500,
        date: now.subtract(const Duration(days: 2)),
        note: 'Gym membership',
        paymentMethod: 'Card',
      ),
      AppTransaction(
        id: 'seed5',
        type: TxType.expense,
        category: TxCategory.bills,
        amount: 1450,
        date: now.subtract(const Duration(days: 3)),
        note: 'Rent & Utilities',
        paymentMethod: 'Card',
      ),
      AppTransaction(
        id: 'seed6',
        type: TxType.expense,
        category: TxCategory.transport,
        amount: 320,
        date: now.subtract(const Duration(days: 5)),
        note: 'Transportation',
        paymentMethod: 'Cash',
      ),
    ]);

    _goals.add(SavingsGoal(
      id: 'goal1',
      name: 'Dream Vacation',
      category: GoalCategory.travel,
      targetAmount: 60000,
      savedAmount: 45000,
      targetDate: DateTime(now.year + 1, 1, 15),
      note: 'Two weeks in Japan with the family.',
    ));
  }
}
