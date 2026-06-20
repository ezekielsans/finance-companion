import 'package:intl/intl.dart';

class Money {
  Money._();

  static final NumberFormat _format = NumberFormat.currency(
    locale: 'en_PH',
    symbol: '₱',
    decimalDigits: 2,
  );

  static String fmt(double value) => _format.format(value);

  /// Compact form used for small pills, e.g. ₱12k
  static String compact(double value) {
    if (value.abs() >= 1000) {
      final k = value / 1000;
      return '₱${k.toStringAsFixed(k.truncateToDouble() == k ? 0 : 1)}k';
    }
    return '₱${value.toStringAsFixed(0)}';
  }
}
