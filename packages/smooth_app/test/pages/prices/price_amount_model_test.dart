import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/pages/prices/price_amount_model.dart';

void main() {
  group('PriceAmountModel.validateDouble', () {
    test('valid prices', () {
      expect(PriceAmountModel.validateDouble('12'), 12.0);
      expect(PriceAmountModel.validateDouble('12.5'), 12.5);
      expect(PriceAmountModel.validateDouble('12,5'), 12.5);
      expect(PriceAmountModel.validateDouble('0.99'), 0.99);
      expect(PriceAmountModel.validateDouble(',99'), 0.99);
      expect(PriceAmountModel.validateDouble('12.'), 12.0);
      expect(PriceAmountModel.validateDouble(' 3 '), 3.0);
    });

    test('zero, negative and empty values', () {
      expect(PriceAmountModel.validateDouble(''), isNull);
      expect(PriceAmountModel.validateDouble('0'), isNull);
      expect(PriceAmountModel.validateDouble('0,00'), isNull);
      expect(PriceAmountModel.validateDouble('-1'), isNull);
    });

    test('not a plain decimal number', () {
      expect(PriceAmountModel.validateDouble('Infinity'), isNull);
      expect(PriceAmountModel.validateDouble('NaN'), isNull);
      expect(PriceAmountModel.validateDouble('1e3'), isNull);
      expect(PriceAmountModel.validateDouble('1.234,56'), isNull);
      expect(PriceAmountModel.validateDouble('12 €'), isNull);
      expect(PriceAmountModel.validateDouble('.'), isNull);
      expect(PriceAmountModel.validateDouble('abc'), isNull);
    });
  });
}
