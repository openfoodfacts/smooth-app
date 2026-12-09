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
      // More than one subdomain: not handled by the in-app navigation.
      expect(
        LaunchUrlHelper.isInAppGuideUrl(
          'https://api.dev.openfoodfacts.org/nova',
        ),
        isFalse,
      );
      expect(LaunchUrlHelper.isInAppGuideUrl('not a url'), isFalse);
    });
  });
}
