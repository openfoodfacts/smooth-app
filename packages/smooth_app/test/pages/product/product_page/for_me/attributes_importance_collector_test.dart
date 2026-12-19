import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/attributes/filters/product_for_me_collection_importance.dart';

void main() {
  // "Food" preferences: every attribute is important.
  final ProductPreferences foodPreferences = ProductPreferences(
    ProductPreferencesSelection(
      getImportance: (_) => PreferenceImportance.ID_IMPORTANT,
    ),
  );

  final List<Attribute> attributes = <Attribute>[
    Attribute(id: 'vegan'),
    Attribute(id: 'palm_oil_free'),
    Attribute(id: 'labels_organic'),
  ];

  List<String?> ids(List<Attribute> list) =>
      list.map((Attribute attribute) => attribute.id).toList();

  group('AttributesImportanceCollector', () {
    test('uses the food preferences by default', () {
      final AttributesImportanceCollector collector =
          AttributesImportanceCollector(foodPreferences);
      attributes.forEach(collector.add);

      expect(ids(collector.importantAttributes), <String>[
        'vegan',
        'palm_oil_free',
        'labels_organic',
      ]);
      expect(collector.mandatoryAttributes, isEmpty);
      expect(collector.veryImportantAttributes, isEmpty);
      expect(collector.notImportantAttributes, isEmpty);
    });

    // cf. https://github.com/openfoodfacts/smooth-app/issues/7745
    test('uses the given importance (e.g. cosmetics preferences)', () {
      const Map<String, String> cosmeticsImportance = <String, String>{
        'vegan': PreferenceImportance.ID_VERY_IMPORTANT,
        'palm_oil_free': PreferenceImportance.ID_MANDATORY,
      };
      final AttributesImportanceCollector collector =
          AttributesImportanceCollector(
            foodPreferences,
            getImportanceId: (String attributeId) =>
                cosmeticsImportance[attributeId] ??
                PreferenceImportance.ID_NOT_IMPORTANT,
          );
      attributes.forEach(collector.add);

      expect(ids(collector.mandatoryAttributes), <String>['palm_oil_free']);
      expect(ids(collector.veryImportantAttributes), <String>['vegan']);
      expect(collector.importantAttributes, isEmpty);
      expect(ids(collector.notImportantAttributes), <String>['labels_organic']);
    });

    test('ignores attributes without id', () {
      final AttributesImportanceCollector collector =
          AttributesImportanceCollector(foodPreferences);
      collector.add(Attribute());

      expect(collector.importantAttributes, isEmpty);
      expect(collector.notImportantAttributes, isEmpty);
    });
  });
}
