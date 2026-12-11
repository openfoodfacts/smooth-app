import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrient_editor_provider.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';

void main() {
  late NutritionContainerHelper helper;
  late List<OrderedNutrient> nutrients;

  setUp(() {
    helper = NutritionContainerHelper(
      orderedNutrients: OrderedNutrients(
        nutrients: <OrderedNutrient>[
          for (final String id in <String>['energy-kj', 'fat', 'iron'])
            OrderedNutrient(
              important: true,
              id: id,
              unit: 'g',
              displayInEditForm: true,
              name: id,
            ),
        ],
      ),
      product: Product(barcode: '1')
        ..nutrition = <String, dynamic>{
          'input_sets': <Map<String, dynamic>>[
            <String, dynamic>{
              'source': 'packaging',
              'preparation': 'as_sold',
              'per': '100g',
              'nutrients': <String, dynamic>{
                'fat': <String, dynamic>{
                  'unit': 'g',
                  'value': 0.5,
                  'value_string': '0.5',
                  'modifier': '<',
                },
              },
            },
          ],
        },
    );
    nutrients = helper.getDisplayableNutrients().toList();
  });

  test('knows the neighbours at both ends', () {
    final NutrientEditorNotifier notifier = NutrientEditorNotifier(
      helper,
      nutrients,
      0,
    );
    expect(notifier.value.previous, isNull);
    expect(notifier.value.next?.id, 'fat');
    notifier.goTo(2);
    expect(notifier.value.previous?.id, 'fat');
    expect(notifier.value.next, isNull);
  });

  test('preselects the stored modifier and keeps edits when moving', () {
    final NutrientEditorNotifier notifier = NutrientEditorNotifier(
      helper,
      nutrients,
      1,
    );
    expect(
      (notifier.value as NutrientEditorValue).modifier,
      NutrientModifier.lessThan,
    );
    notifier.setModifier(NutrientModifier.approximately);
    notifier.setUnit(Unit.MILLI_G);
    notifier.goTo(2);
    expect((notifier.value as NutrientEditorValue).modifier, isNull);
    notifier.goTo(1);
    expect(
      (notifier.value as NutrientEditorValue).modifier,
      NutrientModifier.approximately,
    );
    expect(notifier.value.unit, Unit.MILLI_G);
    expect(helper.isEdited(), isTrue);
  });

  test('switches to not on the packaging and back', () {
    final NutrientEditorNotifier notifier = NutrientEditorNotifier(
      helper,
      nutrients,
      1,
    );
    notifier.setModifier(NutrientModifier.remove);
    expect(notifier.value, isA<NutrientEditorNotSpecified>());
    expect(helper.getModifier(Nutrient.fat), NutrientModifier.remove);
    notifier.setModifier(null);
    expect(notifier.value, isA<NutrientEditorValue>());
    expect(helper.getModifier(Nutrient.fat), isNull);
  });
}
