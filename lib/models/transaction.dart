import 'category.dart';

enum TxType { expense, income }

class AppTransaction {
  final String id;
  final TxType type;
  final TxCategory category;
  final double amount;
  final String note;
  final DateTime date;
  final String paymentMethod;

  AppTransaction({
    required this.id,
    required this.type,
    required this.category,
    required this.amount,
    required this.date,
    this.note = '',
    this.paymentMethod = 'Cash',
  });

  CategoryStyle get style => kCategoryStyles[category]!;
}
