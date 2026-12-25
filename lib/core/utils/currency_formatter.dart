/// Single source of truth for currency formatting across the app.
/// Change [defaultSymbol] here (e.g. from '₹' to '\$') to update every price.
class CurrencyFormatter {
  CurrencyFormatter._();

  static const String defaultSymbol = '₹';
  static const int defaultDecimals = 2;

  static String format(
    double amount, {
    String symbol = defaultSymbol,
    int decimals = defaultDecimals,
  }) {
    final isNegative = amount < 0;
    final formattedValue = amount.abs().toStringAsFixed(decimals);
    return isNegative ? '-$symbol$formattedValue' : '$symbol$formattedValue';
  }
}
