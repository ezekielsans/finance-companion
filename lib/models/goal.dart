import 'category.dart';

class SavingsGoal {
  final String id;
  final String name;
  final GoalCategory category;
  final double targetAmount;
  double savedAmount;
  final DateTime targetDate;
  final String note;

  SavingsGoal({
    required this.id,
    required this.name,
    required this.category,
    required this.targetAmount,
    required this.targetDate,
    this.savedAmount = 0,
    this.note = '',
  });

  CategoryStyle get style => kGoalCategoryStyles[category]!;

  double get progress =>
      targetAmount <= 0 ? 0 : (savedAmount / targetAmount).clamp(0, 1);

  /// Required monthly savings to hit targetDate from today.
  double get requiredMonthly {
    final remaining = (targetAmount - savedAmount).clamp(0, double.infinity);
    final now = DateTime.now();
    final months = ((targetDate.year - now.year) * 12 +
            (targetDate.month - now.month))
        .clamp(1, 1000);
    return remaining / months;
  }
}
