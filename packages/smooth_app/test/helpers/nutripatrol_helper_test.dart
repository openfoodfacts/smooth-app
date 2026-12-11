import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/helpers/nutripatrol_helper.dart';

void main() {
  group('NutriPatrolHelper.getProductFlagUrl', () {
    final Product product = Product(barcode: '3017620422003')
      ..productType = ProductType.food;

    test('product report, as before', () {
      final Uri uri = Uri.parse(NutriPatrolHelper.getProductFlagUrl(product));

      expect(uri.host, 'nutripatrol.openfoodfacts.org');
      expect(uri.path, '/flag/product/');
      expect(uri.queryParameters, <String, String>{
        'barcode': '3017620422003',
        'source': 'mobile',
        'flavor': 'off',
      });
    });

    // cf. https://github.com/openfoodfacts/smooth-app/issues/7124
    test('prefilled comment (e.g. a folksonomy property)', () {
      final Uri uri = Uri.parse(
        NutriPatrolHelper.getProductFlagUrl(
          product,
          comment: 'Folksonomy property: color = red & blue',
        ),
      );

      expect(
        uri.queryParameters['comment'],
        'Folksonomy property: color = red & blue',
      );
    });

    test('flavor of other product types', () {
      expect(
        Uri.parse(
          NutriPatrolHelper.getProductFlagUrl(
            Product(barcode: '1')..productType = ProductType.beauty,
          ),
        ).queryParameters['flavor'],
        'obf',
      );
    });
  });
}
