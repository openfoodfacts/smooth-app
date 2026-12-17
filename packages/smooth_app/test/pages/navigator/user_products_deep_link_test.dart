import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/pages/navigator/user_products_deep_link.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';

void main() {
  UserSearchType? parse(String url, String? userId) =>
      getUserSearchTypeFromDeepLink(Uri.parse(url).pathSegments, userId);

  group('User products deep links', () {
    test('/contributor/<me> opens "Products I added" (#4173)', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/teolemon',
          'teolemon',
        ),
        UserSearchType.CONTRIBUTOR,
      );
    });

    test('/photographer/<me> opens "Products I photographed" (#4174)', () {
      expect(
        parse('https://fr.openfoodfacts.org/photographer/teolemon', 'teolemon'),
        UserSearchType.PHOTOGRAPHER,
      );
    });

    test('ignores the case of the user id and a trailing slash', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/TeoLemon/',
          'teolemon',
        ),
        UserSearchType.CONTRIBUTOR,
      );
    });

    test('supports user ids made only of digits', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/12345678',
          '12345678',
        ),
        UserSearchType.CONTRIBUTOR,
      );
    });

    test('does not decode the user id twice', () {
      expect(
        parse('https://world.openfoodfacts.org/contributor/a%25zz', 'a%zz'),
        UserSearchType.CONTRIBUTOR,
      );
    });

    test('keeps opening the website for another user', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/someone',
          'teolemon',
        ),
        isNull,
      );
    });

    test('keeps opening the website when nobody is logged in', () {
      expect(
        parse('https://world.openfoodfacts.org/contributor/teolemon', null),
        isNull,
      );
    });

    test('keeps opening the website for sub pages and other paths', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/teolemon/2',
          'teolemon',
        ),
        isNull,
      );
      expect(
        parse('https://world.openfoodfacts.org/editor/teolemon', 'teolemon'),
        isNull,
      );
      expect(
        parse('https://world.openfoodfacts.org/contributor', 'teolemon'),
        isNull,
      );
      expect(
        parse(
          'https://world.openfoodfacts.org/product/3017620422003',
          'teolemon',
        ),
        isNull,
      );
    });
  });
}
