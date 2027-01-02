import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/intl.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/helpers/text_input_formatters_helper.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/query/product_query.dart';

import '../../tests_utils/mocks.dart';

const String _packaging = 'packaging';
const String _manufacturer = 'manufacturer';

final NumberFormat _format = NutritionContainerHelper.getNumberFormat('en');

final OrderedNutrients _orderedNutrients = OrderedNutrients(
  nutrients: <OrderedNutrient>[
    for (final String id in <String>[
      'energy-kj',
      'fat',
      'sugars',
      'iron',
      'vitamin-b9',
      'copper',
    ])
      OrderedNutrient(
        important: true,
        id: id,
        unit: 'g',
        displayInEditForm: true,
        name: id,
      ),
    for (final String id in <String>['calcium', 'magnesium'])
      OrderedNutrient(
        important: false,
        id: id,
        unit: 'g',
        displayInEditForm: false,
        name: id,
      ),
  ],
);

Map<String, dynamic> _value(String unit, String valueString) =>
    <String, dynamic>{
      'unit': unit,
      'value': num.parse(valueString),
      'value_string': valueString,
    };

Map<String, dynamic> _inputSet(
  String source,
  String per,
  Map<String, Map<String, dynamic>> nutrients, {
  String preparation = 'as_sold',
}) => <String, dynamic>{
  'source': source,
  'preparation': preparation,
  'per': per,
  'nutrients': nutrients,
};

NutritionContainerHelper _helper(
  List<Map<String, dynamic>> sets, {
  String? servingSize,
  bool? noNutritionData,
}) => NutritionContainerHelper(
  orderedNutrients: _orderedNutrients,
  product: Product(barcode: '1', servingSize: servingSize)
    ..nutrition = <String, dynamic>{
      'input_sets': sets,
      'no_nutrition_data_on_packaging': ?noNutritionData,
    },
);

void _type(
  NutritionContainerHelper helper,
  Nutrient nutrient,
  String text,
) => helper.setNutrientValueText(nutrient, text, _format);

/// Runs the extraction, with a photo that has these [nutrients].
Future<void> _extract(
  NutritionContainerHelper helper,
  List<String> nutrients, {
  bool hasTypedValues = false,
}) => http.runWithClient(
  () => helper.fetchRobotoffExtraction(
    Product(barcode: '1'),
    hasTypedValues: () => hasTypedValues,
  ),
  () => MockClient(
    (_) async => http.Response(
      jsonEncode(<String, dynamic>{
        'status': 'found',
        'count': 1,
        'insights': <Map<String, dynamic>>[
          <String, dynamic>{
            'data': <String, dynamic>{
              'nutrients': <String, dynamic>{
                for (final String nutrient in nutrients)
                  nutrient: <String, dynamic>{'value': '6', 'unit': 'g'},
              },
            },
          },
        ],
      }),
      200,
    ),
  ),
);

String? _body(NutritionContainerHelper helper) {
  final List<Product> products = helper.getChangedProducts('1');
  return products.isEmpty || products.first.nutrition == null
      ? null
      : jsonEncode(products.first.nutrition);
}

String _expected(List<Map<String, dynamic>> inputSets) =>
    jsonEncode(<String, dynamic>{'input_sets': inputSets});

void main() {
  group('NutritionContainerHelper format', () {
    test('suits the input field', () {
      for (final String locale in <String>['en', 'fr']) {
        final NumberFormat format = NutritionContainerHelper.getNumberFormat(
          locale,
        );
        expect(() => DecimalSeparatorRewriter(format), returnsNormally);
        expect(
          format.format(1.6042e-06),
          locale == 'en' ? '0.0000016' : '0,0000016',
        );
      }
    });
  });

  group('NutritionContainerHelper load', () {
    test('reads the packaging values and units', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '12.5'),
          'iron': _value('mg', '5'),
        }),
      ]);
      expect(helper.perSize, PerSize.oneHundredGrams);
      expect(helper.getValue(Nutrient.fat), 12.5);
      expect(helper.getValue(Nutrient.iron), 5);
      expect(helper.getUnit(Nutrient.iron), Unit.MILLI_G);
      expect(helper.getUnit(Nutrient.sugars), Unit.G);
    });

    test('reads a manufacturer value under the packaging one', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_manufacturer, '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '2'),
          'iron': _value('mg', '3'),
          'energy-kcal': _value('kcal', '100'),
        }),
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '1'),
        }),
      ]);
      expect(helper.getValue(Nutrient.fat), 1);
      expect(helper.isFromManufacturer(Nutrient.fat), isFalse);
      expect(helper.getValue(Nutrient.iron), 3);
      expect(helper.getUnit(Nutrient.iron), Unit.MILLI_G);
      expect(helper.isFromManufacturer(Nutrient.iron), isTrue);
      expect(helper.getValue(Nutrient.energyKJ), 419);
      expect(helper.isFromManufacturer(Nutrient.energyKJ), isTrue);
    });

    test('opens on the per size of the packaging values', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_manufacturer, '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '2'),
        }),
        _inputSet(_packaging, 'serving', <String, Map<String, dynamic>>{
          'fat': _value('g', '8'),
        }),
      ]);
      expect(helper.perSize, PerSize.serving);
      expect(helper.getValue(Nutrient.fat), 8);
    });

    test('opens on the manufacturer serving set', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_manufacturer, 'serving', <String, Map<String, dynamic>>{
          'fat': _value('g', '8'),
        }),
      ]);
      expect(helper.perSize, PerSize.serving);
      expect(helper.getValue(Nutrient.fat), 8);
    });

    test('ignores prepared and estimate sets', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, 'serving', <String, Map<String, dynamic>>{
          'fat': _value('g', '1'),
        }, preparation: 'prepared'),
        _inputSet('estimate', '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '2'),
        }),
      ]);
      expect(helper.perSize, PerSize.oneHundredGrams);
      expect(helper.getValue(Nutrient.fat), isNull);
    });

    test('opens on the serving set when the 100g set is empty', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, 'serving', <String, Map<String, dynamic>>{
          'fat': _value('g', '8'),
        }),
      ]);
      expect(helper.perSize, PerSize.serving);
      expect(helper.getValue(Nutrient.fat), 8);
    });

    test('shows a stored exponent without exponent', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'vitamin-b9': <String, dynamic>{
            'unit': 'g',
            'value': 3.1e-05,
            'value_string': '3.1e-05',
          },
        }),
      ]);
      expect(_format.format(helper.getValue(Nutrient.vitaminB9)), '0.000031');
    });

    test('computes energy in kJ from kcal', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'energy-kcal': _value('kcal', '100'),
        }),
        _inputSet(_manufacturer, '100g', <String, Map<String, dynamic>>{
          'energy-kcal': _value('kcal', '200'),
        }),
      ]);
      expect(helper.getValue(Nutrient.energyKJ), 419);
      expect(helper.isFromManufacturer(Nutrient.energyKJ), isFalse);
    });

    test('computes energy in kJ from packaging kcal over manufacturer kJ', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'energy-kcal': _value('kcal', '100'),
        }),
        _inputSet(_manufacturer, '100g', <String, Map<String, dynamic>>{
          'energy-kj': _value('kJ', '837'),
        }),
      ]);
      expect(helper.getValue(Nutrient.energyKJ), 419);
      expect(helper.isFromManufacturer(Nutrient.energyKJ), isFalse);
    });

    NutritionContainerHelper oldValuesHelper(
      Map<String, Map<String, dynamic>> manufacturer,
      Map<String, num> oldValues, {
      String per = '100g',
    }) => NutritionContainerHelper(
      orderedNutrients: _orderedNutrients,
      product:
          Product.fromJson(<String, dynamic>{
              'code': '1',
              'nutriments': oldValues,
            })
            ..nutrition = <String, dynamic>{
              'input_sets': <Map<String, dynamic>>[
                if (manufacturer.isNotEmpty)
                  _inputSet(_manufacturer, per, manufacturer),
              ],
            },
    );

    test('opens on the manufacturer per size over old values', () {
      final NutritionContainerHelper helper = oldValuesHelper(
        <String, Map<String, dynamic>>{'fat': _value('g', '3')},
        <String, num>{'fat_100g': 10, 'fat_serving': 3},
        per: 'serving',
      );
      expect(helper.perSize, PerSize.serving);
      expect(helper.getValue(Nutrient.fat), 3);
      expect(helper.isFromManufacturer(Nutrient.fat), isTrue);
    });

    test('opens on the per size of old values only', () {
      final NutritionContainerHelper helper = oldValuesHelper(
        <String, Map<String, dynamic>>{},
        <String, num>{'fat_serving': 3},
      );
      expect(helper.perSize, PerSize.serving);
      expect(helper.getValue(Nutrient.fat), 3);
      expect(helper.isFromManufacturer(Nutrient.fat), isFalse);
    });

    test('reads a manufacturer value over an old value', () {
      final NutritionContainerHelper helper = oldValuesHelper(
        <String, Map<String, dynamic>>{
          'fat': _value('g', '3'),
          'energy-kj': _value('kJ', '837'),
        },
        <String, num>{'fat_100g': 3, 'sugars_100g': 5, 'energy-kcal_100g': 100},
      );
      expect(helper.getValue(Nutrient.fat), 3);
      expect(helper.isFromManufacturer(Nutrient.fat), isTrue);
      expect(helper.getValue(Nutrient.energyKJ), 837);
      expect(helper.isFromManufacturer(Nutrient.energyKJ), isTrue);
      expect(helper.isFromManufacturer(Nutrient.sugars), isFalse);
      helper.perSize = PerSize.serving;
      expect(_body(helper), isNot(contains('"fat"')));
      expect(_body(helper), isNot(contains('"energy-kj"')));
      expect(_body(helper), contains('"sugars"'));
    });

    test('computes energy in kJ from manufacturer kcal over old kJ', () {
      final NutritionContainerHelper helper = oldValuesHelper(
        <String, Map<String, dynamic>>{'energy-kcal': _value('kcal', '100')},
        <String, num>{'energy-kj_100g': 837},
      );
      expect(helper.getValue(Nutrient.energyKJ), 419);
      expect(helper.isFromManufacturer(Nutrient.energyKJ), isTrue);
    });

    test('reads the no nutrition data flag', () {
      expect(_helper(<Map<String, dynamic>>[]).noNutritionData, isFalse);
      expect(
        _helper(
          <Map<String, dynamic>>[],
          noNutritionData: true,
        ).noNutritionData,
        isTrue,
      );
    });
  });

  group('NutritionContainerHelper save', () {
    final List<Map<String, dynamic>> sets = <Map<String, dynamic>>[
      _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
        'fat': _value('g', '12.5'),
        'iron': _value('mg', '5'),
        'vitamin-b9': _value('µg', '30'),
      }),
      _inputSet(_packaging, 'serving', <String, Map<String, dynamic>>{
        'fat': _value('g', '8'),
      }),
      _inputSet(_manufacturer, '100g', <String, Map<String, dynamic>>{
        'copper': _value('mg', '0.5'),
      }),
    ];

    test('sends nothing when nothing changed', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.fat, '12.5');
      expect(helper.getChangedProducts('1'), isEmpty);
    });

    test('sends only the changed nutrient, with its unit', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.iron, '6');
      expect(
        _body(helper),
        _expected(<Map<String, dynamic>>[
          <String, dynamic>{
            'per': '100g',
            'preparation': 'as_sold',
            'source': 'packaging',
            'nutrients': <String, dynamic>{
              'iron': <String, dynamic>{'unit': 'mg', 'value_string': '6'},
            },
          },
        ]),
      );
    });

    test('keeps micrograms and writes no exponent', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.vitaminB9, '0.000031');
      final String body = _body(helper)!;
      expect(
        body,
        contains('"vitamin-b9":{"unit":"µg","value_string":"0.000031"}'),
      );
      expect(body.contains('e-'), isFalse);
    });

    test('sends the new unit with the unchanged value', () {
      final NutritionContainerHelper helper = _helper(sets);
      helper.setNutrientUnit(Nutrient.iron, Unit.MICRO_G);
      expect(
        _body(helper),
        contains('"iron":{"unit":"µg","value_string":"5"}'),
      );
    });

    test('keeps the stored modifier on a unit change', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'fat': <String, dynamic>{..._value('g', '0.5'), 'modifier': '<'},
        }),
      ]);
      helper.setNutrientUnit(Nutrient.fat, Unit.MILLI_G);
      expect(
        _body(helper),
        contains('"fat":{"unit":"mg","value_string":"0.5","modifier":"<"}'),
      );
    });

    test('sends the text as typed', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.iron, ' 6.50 ');
      expect(
        _body(helper),
        contains('"iron":{"unit":"mg","value_string":"6.50"}'),
      );
      helper.setNutrientValueText(
        Nutrient.iron,
        '6,50',
        NutritionContainerHelper.getNumberFormat('fr'),
      );
      expect(
        _body(helper),
        contains('"iron":{"unit":"mg","value_string":"6.50"}'),
      );
    });

    test('keeps the stored text on a unit change', () {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[
        _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
          'fat': _value('g', '0.50'),
          'vitamin-b9': <String, dynamic>{
            'unit': 'g',
            'value': 3.1e-05,
            'value_string': '3.1e-05',
          },
        }),
      ]);
      helper.setNutrientUnit(Nutrient.fat, Unit.MILLI_G);
      helper.setNutrientUnit(Nutrient.vitaminB9, Unit.MILLI_G);
      final String body = _body(helper)!;
      expect(body, contains('"fat":{"unit":"mg","value_string":"0.50"}'));
      expect(
        body,
        contains('"vitamin-b9":{"unit":"mg","value_string":"0.000031"}'),
      );
    });

    test('ignores text that is not a number', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.fat, '1.2.3');
      expect(helper.getChangedProducts('1'), isEmpty);
    });

    test('clears a nutrient marked as missing', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.fat, '-');
      expect(_body(helper), contains('"fat":{"unit":"g","value_string":""}'));
    });

    test('clears a nutrient with an empty value string', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.fat, '');
      expect(_body(helper), contains('"fat":{"unit":"g","value_string":""}'));
    });

    test('sends a typed manufacturer value to the packaging set', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.copper, '0.6');
      expect(
        _body(helper),
        _expected(<Map<String, dynamic>>[
          <String, dynamic>{
            'per': '100g',
            'preparation': 'as_sold',
            'source': 'packaging',
            'nutrients': <String, dynamic>{
              'copper': <String, dynamic>{'unit': 'mg', 'value_string': '0.6'},
            },
          },
        ]),
      );
    });

    test('sends the new unit with an unchanged manufacturer value', () {
      final NutritionContainerHelper helper = _helper(sets);
      helper.setNutrientUnit(Nutrient.copper, Unit.MICRO_G);
      expect(
        _body(helper),
        contains('"copper":{"unit":"µg","value_string":"0.5"}'),
      );
    });

    test('does not clear a manufacturer value', () {
      final NutritionContainerHelper helper = _helper(sets);
      _type(helper, Nutrient.copper, '');
      expect(helper.getChangedProducts('1'), isEmpty);
    });

    test('ignores a unit change on an empty nutrient', () {
      final NutritionContainerHelper helper = _helper(sets);
      helper.setNutrientUnit(Nutrient.sugars, Unit.MILLI_G);
      expect(helper.getChangedProducts('1'), isEmpty);
    });

    test('moves the values to the per size picked by the end-user', () {
      final NutritionContainerHelper helper = _helper(sets)
        ..perSize = PerSize.serving;
      _type(helper, Nutrient.fat, '9');
      expect(
        _body(helper),
        _expected(<Map<String, dynamic>>[
          <String, dynamic>{
            'per': '100g',
            'preparation': 'as_sold',
            'source': 'packaging',
            'nutrients': <String, dynamic>{
              'fat': <String, dynamic>{'unit': 'g', 'value_string': ''},
              'iron': <String, dynamic>{'unit': 'mg', 'value_string': ''},
              'vitamin-b9': <String, dynamic>{'unit': 'µg', 'value_string': ''},
            },
          },
          <String, dynamic>{
            'per': 'serving',
            'preparation': 'as_sold',
            'source': 'packaging',
            'nutrients': <String, dynamic>{
              'fat': <String, dynamic>{'unit': 'g', 'value_string': '9'},
              'iron': <String, dynamic>{'unit': 'mg', 'value_string': '5'},
              'vitamin-b9': <String, dynamic>{
                'unit': 'µg',
                'value_string': '30',
              },
            },
          },
        ]),
      );
    });

    test('saves the serving size and the flag apart from the values', () {
      final NutritionContainerHelper helper = _helper(sets, servingSize: '30 g')
        ..setServingText('40 g')
        ..noNutritionData = true;
      _type(helper, Nutrient.iron, '6');
      final List<Product> products = helper.getChangedProducts('1');
      expect(products, hasLength(2));
      expect(products[0].servingSize, '40 g');
      expect(products[0].nutrition, isNotNull);
      expect(products[0].noNutritionData, isNull);
      expect(products[1].noNutritionData, isTrue);
      expect(products[1].nutrition, isNull);
    });

    test('does not send an unchanged serving size', () {
      final NutritionContainerHelper helper = _helper(sets, servingSize: '30 g')
        ..setServingText('30 g');
      expect(helper.getChangedProducts('1'), isEmpty);
    });
  });

  group('NutritionContainerHelper extraction', () {
    final List<Map<String, dynamic>> servingSets = <Map<String, dynamic>>[
      _inputSet(_packaging, 'serving', <String, Map<String, dynamic>>{
        'fat': _value('g', '6'),
      }),
    ];
    final List<Map<String, dynamic>> hundredGramsSets = <Map<String, dynamic>>[
      _inputSet(_packaging, '100g', <String, Map<String, dynamic>>{
        'fat': _value('g', '21'),
      }),
    ];

    setUpAll(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      await mockMatomo();
      OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'extraction-test');
      ProductQuery.uriRobotoffHelper = uriHelperRobotoffTest;
      await ProductQuery.setCountry(
        await UserPreferences.getUserPreferences(),
        'us',
      );
    });

    test('keeps the serving values per serving', () async {
      for (final List<String> nutrients in <List<String>>[
        <String>['fat_serving'],
        <String>['fat_100g'],
        <String>['fat_100g', 'fat_serving'],
      ]) {
        final NutritionContainerHelper helper = _helper(servingSets);
        await _extract(helper, nutrients);
        expect(helper.robotoffNutrientExtraction, isNotNull);
        expect(helper.perSize, PerSize.serving, reason: '$nutrients');
        expect(helper.getChangedProducts('1'), isEmpty);
      }
    });

    test('keeps the 100g values per 100g', () async {
      for (final List<String> nutrients in <List<String>>[
        <String>['fat_serving'],
        <String>['fat_100g'],
        <String>['fat_100g', 'fat_serving'],
      ]) {
        final NutritionContainerHelper helper = _helper(hundredGramsSets);
        await _extract(helper, nutrients);
        expect(helper.perSize, PerSize.oneHundredGrams, reason: '$nutrients');
        expect(helper.getChangedProducts('1'), isEmpty);
      }
    });

    test('without values, is per serving only if the photo is', () async {
      for (final (List<String> nutrients, PerSize expected)
          in <(List<String>, PerSize)>[
            (<String>['fat_serving'], PerSize.serving),
            (<String>['fat_100g'], PerSize.oneHundredGrams),
            (<String>['fat_100g', 'fat_serving'], PerSize.oneHundredGrams),
            (<String>['serving_size'], PerSize.oneHundredGrams),
          ]) {
        final NutritionContainerHelper helper = _helper(
          <Map<String, dynamic>>[],
        );
        await _extract(helper, nutrients);
        expect(helper.perSize, expected, reason: '$nutrients');
        expect(helper.isEdited(), isFalse, reason: '$nutrients');
      }
    });

    test('saves the values typed after the switch per serving', () async {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[]);
      await _extract(helper, <String>['fat_serving']);
      _type(helper, Nutrient.fat, '6');
      expect(
        _body(helper),
        _expected(<Map<String, dynamic>>[
          <String, dynamic>{
            'per': 'serving',
            'preparation': 'as_sold',
            'source': 'packaging',
            'nutrients': <String, dynamic>{
              'fat': <String, dynamic>{'unit': 'g', 'value_string': '6'},
            },
          },
        ]),
      );
    });

    test('does not change the per size of typed values', () async {
      final NutritionContainerHelper helper = _helper(<Map<String, dynamic>>[]);
      await _extract(helper, <String>['fat_serving'], hasTypedValues: true);
      expect(helper.perSize, PerSize.oneHundredGrams);
    });

    test('adds the extracted nutrients of the per size', () async {
      for (final (List<Map<String, dynamic>> sets, Nutrient added)
          in <(List<Map<String, dynamic>>, Nutrient)>[
            (servingSets, Nutrient.calcium),
            (hundredGramsSets, Nutrient.magnesium),
          ]) {
        final NutritionContainerHelper helper = _helper(sets);
        await _extract(helper, <String>['calcium_serving', 'magnesium_100g']);
        expect(
          helper
              .getDisplayableNutrients()
              .map((OrderedNutrient item) => item.nutrient)
              .where(
                (Nutrient? nutrient) =>
                    nutrient == Nutrient.calcium ||
                    nutrient == Nutrient.magnesium,
              ),
          <Nutrient>[added],
        );
      }
    });

    test('adds the extracted nutrients of the new per size', () async {
      final NutritionContainerHelper helper = _helper(servingSets);
      await _extract(helper, <String>['magnesium_100g']);
      Iterable<Nutrient?> displayed() => helper.getDisplayableNutrients().map(
        (OrderedNutrient item) => item.nutrient,
      );
      expect(displayed(), isNot(contains(Nutrient.magnesium)));
      helper.perSize = PerSize.oneHundredGrams;
      expect(displayed(), contains(Nutrient.magnesium));
    });
  });
}
