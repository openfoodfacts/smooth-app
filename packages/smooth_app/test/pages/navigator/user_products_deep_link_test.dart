import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/pages/navigator/user_products_deep_link.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';

void main() {
  UserSearchType? parse(String url, String? userId) =>
      getUserSearchTypeFromDeepLink(Uri.parse(url), userId);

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

    test('supports food hosts on .org, .net, and path-only URIs', () {
      for (final String url in <String>[
        'https://openfoodfacts.org/contributor/teolemon',
        'https://WORLD.OPENFOODFACTS.ORG/contributor/teolemon',
        'https://world.openfoodfacts.net/contributor/teolemon',
        '/contributor/teolemon',
      ]) {
        expect(
          parse(url, 'teolemon'),
          UserSearchType.CONTRIBUTOR,
          reason: url,
        );
      }
    });

    test('keeps non-food and untrusted hosts on the website', () {
      for (final String url in <String>[
        'https://world.openbeautyfacts.org/contributor/teolemon',
        'https://fr.openbeautyfacts.org/photographer/teolemon',
        'https://openbeautyfacts.org/contributor/teolemon',
        'https://world.openpetfoodfacts.org/contributor/teolemon',
        'https://world.openproductsfacts.org/contributor/teolemon',
        'https://example.com/contributor/teolemon',
        'https://openfoodfacts.org.evil.example/contributor/teolemon',
        'https://evilopenfoodfacts.org/contributor/teolemon',
      ]) {
        expect(parse(url, 'teolemon'), isNull, reason: url);
      }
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

  group('isUserProductsDeepLinkPath', () {
    test('identifies contributor and photographer profile paths', () {
      for (final String url in <String>[
        'https://world.openbeautyfacts.org/contributor/12345678',
        'https://world.openfoodfacts.org/photographer/someone/',
        'https://world.openfoodfacts.org/contributor/teolemon/2',
      ]) {
        expect(isUserProductsDeepLinkPath(Uri.parse(url)), isTrue, reason: url);
      }
      for (final String url in <String>[
        'https://world.openfoodfacts.org/product/3017620422003',
        'https://world.openfoodfacts.org/editor/teolemon',
        'https://world.openfoodfacts.org/contributor',
      ]) {
        expect(
          isUserProductsDeepLinkPath(Uri.parse(url)),
          isFalse,
          reason: url,
        );
      }
    });
  });
}
