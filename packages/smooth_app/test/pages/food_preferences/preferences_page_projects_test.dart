import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';

void main() {
  group('PreferencesPageProjects.fromProductType', () {
    test('returns the project of each product type', () {
      expect(
        PreferencesPageProjects.fromProductType(ProductType.food),
        PreferencesPageProjects.food,
      );
      expect(
        PreferencesPageProjects.fromProductType(ProductType.beauty),
        PreferencesPageProjects.beauty,
      );
      expect(
        PreferencesPageProjects.fromProductType(ProductType.petFood),
        PreferencesPageProjects.pets,
      );
      expect(
        PreferencesPageProjects.fromProductType(ProductType.product),
        PreferencesPageProjects.products,
      );
    });

    test('returns null for an unknown product type', () {
      expect(PreferencesPageProjects.fromProductType(null), isNull);
    });

    test('is consistent with productType', () {
      for (final PreferencesPageProjects project
          in PreferencesPageProjects.values) {
        expect(
          PreferencesPageProjects.fromProductType(project.productType),
          project,
        );
      }
    });
  });
}
