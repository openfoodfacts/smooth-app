import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/pages/navigator/external_page.dart';

void main() {
  group('ExternalPage.isOpenFoodFactsUrl', () {
    test('Open Food Facts and sister project hosts', () {
      for (final String url in <String>[
        'https://world.openfoodfacts.org/discover',
        'https://wiki.openfoodfacts.org/Data_fields',
        'https://openfoodfacts.org',
        'https://fr.openbeautyfacts.org/product/123',
        'https://world.openpetfoodfacts.org',
        'https://world.openproductsfacts.org',
        'https://world.openfoodfacts.net',
        'https://PRICES.OpenFoodFacts.org',
      ]) {
        expect(ExternalPage.isOpenFoodFactsUrl(url), isTrue, reason: url);
      }
    });

    test('other hosts', () {
      for (final String url in <String>[
        'https://evil.example',
        'https://openfoodfacts.org.evil.example',
        'https://evilopenfoodfacts.org',
        'https://openfoodfacts.org@evil.example',
        'https://openbeautyfacts.net',
        'https',
      ]) {
        expect(ExternalPage.isOpenFoodFactsUrl(url), isFalse, reason: url);
      }
    });
  });

  group('ExternalPage.rewritePath', () {
    test(
      'Open Food Facts address is kept',
      () async => expect(
        await ExternalPage.rewritePath(
          'https://wiki.openfoodfacts.org/Data_fields',
        ),
        'https://wiki.openfoodfacts.org/Data_fields',
      ),
    );
  });
}
