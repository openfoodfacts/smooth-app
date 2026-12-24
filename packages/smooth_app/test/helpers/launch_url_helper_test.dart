import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/helpers/launch_url_helper.dart';

void main() {
  // cf. https://github.com/openfoodfacts/smooth-app/issues/6942
  group('LaunchUrlHelper.isInAppGuideUrl', () {
    test('website pages with an in-app guide', () {
      expect(
        LaunchUrlHelper.isInAppGuideUrl('https://world.openfoodfacts.org/nova'),
        isTrue,
      );
      expect(
        LaunchUrlHelper.isInAppGuideUrl(
          'https://world.openfoodfacts.org/green-score',
        ),
        isTrue,
      );
      expect(
        LaunchUrlHelper.isInAppGuideUrl(
          'https://fr.openfoodfacts.org/nutriscore-v2',
        ),
        isTrue,
      );
    });

    test('guide path, whatever the case or the subdomain', () {
      expect(
        LaunchUrlHelper.getInAppGuidePath(
          'https://world.openfoodfacts.org/nova',
        ),
        '/nova',
      );
      expect(
        LaunchUrlHelper.getInAppGuidePath(
          'HTTPS://WORLD.OPENFOODFACTS.ORG/nova',
        ),
        '/nova',
      );
      expect(
        LaunchUrlHelper.getInAppGuidePath(
          'https://fr.pro.openfoodfacts.org/nova',
        ),
        '/nova',
      );
      expect(
        LaunchUrlHelper.getInAppGuidePath(
          'https://world.openfoodfacts.net/green-score',
        ),
        '/green-score',
      );
      expect(
        LaunchUrlHelper.getInAppGuidePath(
          'https://world.openfoodfacts.org/nutriscore',
        ),
        isNull,
      );
    });

    test('other pages and other websites', () {
      expect(
        LaunchUrlHelper.isInAppGuideUrl(
          'https://world.openfoodfacts.org/nutriscore',
        ),
        isFalse,
      );
      expect(
        LaunchUrlHelper.isInAppGuideUrl(
          'https://world.openfoodfacts.org/product/3017620422003',
        ),
        isFalse,
      );
      expect(
        LaunchUrlHelper.isInAppGuideUrl('https://example.com/nova'),
        isFalse,
      );
      expect(
        LaunchUrlHelper.isInAppGuideUrl('https://openfoodfacts.org.evil/nova'),
        isFalse,
      );
      expect(LaunchUrlHelper.isInAppGuideUrl('not a url'), isFalse);
    });
  });
}
