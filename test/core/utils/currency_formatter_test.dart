import 'package:flutter_test/flutter_test.dart';
import 'package:nga/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter Tests', () {
    test('Formats positive amount with default INR symbol and decimals', () {
      expect(CurrencyFormatter.format(2.99), '₹2.99');
      expect(CurrencyFormatter.format(5), '₹5.00');
    });

    test('Supports custom symbol and decimals', () {
      expect(
        CurrencyFormatter.format(120.5, symbol: '\$', decimals: 1),
        '\$120.5',
      );
    });

    test('Places minus sign before currency symbol for negative values', () {
      expect(CurrencyFormatter.format(-3.5), '-₹3.50');
    });
  });
}
