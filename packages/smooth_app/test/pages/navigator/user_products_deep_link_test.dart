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

    test('/editor/<me> opens "Products I edited" (#4171)', () {
      expect(
        parse('https://world.openfoodfacts.org/editor/teolemon', 'teolemon'),
        UserSearchType.INFORMER,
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
        parse('https://world.openfoodfacts.org/contributor/123456', '123456'),
        UserSearchType.CONTRIBUTOR,
      );
    });

    test('ignores unknown or malformed routes', () {
      expect(
        parse('https://world.openfoodfacts.org/whatever/teolemon', 'teolemon'),
        isNull,
      );
      expect(
        parse('https://world.openfoodfacts.org/contributor/', 'teolemon'),
        isNull,
      );
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/teolemon/2',
          'teolemon',
        ),
        isNull,
      );
    });

    test('ignores another user, or no logged in user', () {
      expect(
        parse(
          'https://world.openfoodfacts.org/contributor/someone-else',
          'teolemon',
        ),
        isNull,
      );
      expect(
        parse('https://world.openfoodfacts.org/contributor/teolemon', null),
        isNull,
      );
      expect(
        parse('https://world.openfoodfacts.org/contributor/teolemon', ''),
        isNull,
      );
    });
  });
}
