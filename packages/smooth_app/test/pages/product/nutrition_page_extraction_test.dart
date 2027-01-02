import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrition_page.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_facts_editor.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

class _NoRiveFile implements FileLoader {
  @override
  Future<File> file() => Completer<File>().future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Without pending changes.
class _UpToDateProductProvider extends Fake implements UpToDateProductProvider {
  @override
  void showInterest(String barcode) {}

  @override
  void loseInterest(String barcode) {}

  @override
  Product getLocalUpToDate(Product initialProduct) => initialProduct;
}

class _LocalDatabase extends MockLocalDatabase {
  @override
  final UpToDateProductProvider upToDate = _UpToDateProductProvider();
}

final OrderedNutrients _orderedNutrients = OrderedNutrients(
  nutrients: <OrderedNutrient>[
    for (final String id in <String>['energy-kj', 'fat'])
      OrderedNutrient(
        important: true,
        id: id,
        unit: 'g',
        displayInEditForm: true,
        name: id,
      ),
  ],
);

/// Opens the nutrition page of a product with this [fat] value.
Future<NutritionContainerHelper> _pumpPage(
  WidgetTester tester, {
  String? per,
  String? fat,
}) async {
  tester.view.physicalSize = const Size(1200, 3000);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  final UserPreferences userPreferences =
      await UserPreferences.getUserPreferences();
  final ProductPreferences productPreferences = ProductPreferences(
    ProductPreferencesSelection(
      setImportance: userPreferences.setImportance,
      getImportance: userPreferences.getImportance,
      notify: () {},
    ),
  );
  await tester.pumpWidget(
    Provider<FileLoader>.value(
      value: _NoRiveFile(),
      child: MockSmoothApp(
        userPreferences,
        UserManagementProvider(),
        productPreferences,
        ThemeProvider(userPreferences),
        TextContrastProvider(userPreferences),
        ColorProvider(userPreferences),
        NutritionPageLoaded(
          Product(barcode: '1')
            ..nutrition = <String, dynamic>{
              'input_sets': <Map<String, dynamic>>[
                if (fat != null)
                  <String, dynamic>{
                    'source': 'packaging',
                    'preparation': 'as_sold',
                    'per': per,
                    'nutrients': <String, dynamic>{
                      'fat': <String, dynamic>{
                        'unit': 'g',
                        'value': num.parse(fat),
                        'value_string': fat,
                      },
                    },
                  },
              ],
            },
          _orderedNutrients,
          isLoggedInMandatory: false,
        ),
        localDatabase: _LocalDatabase(),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
  return Provider.of<NutritionContainerHelper>(
    tester.element(find.byType(NutrientRow).first),
    listen: false,
  );
}

/// Taps "Extract now", with a photo that has these fat values.
Future<void> _extract(WidgetTester tester, Map<String, String> fat) =>
    http.runWithClient(
      () async {
        await tester.tap(find.text('Extract now'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
      },
      () => MockClient(
        (_) async => http.Response(
          jsonEncode(<String, dynamic>{
            'status': 'found',
            'count': 1,
            'insights': <Map<String, dynamic>>[
              <String, dynamic>{
                'data': <String, dynamic>{
                  'nutrients': <String, dynamic>{
                    for (final MapEntry<String, String> entry in fat.entries)
                      'fat_${entry.key}': <String, dynamic>{
                        'value': entry.value,
                        'unit': 'g',
                      },
                  },
                },
              },
            ],
          }),
          200,
        ),
      ),
    );

void main() {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    await mockMatomo();
    OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'extraction-test');
    OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
      OpenFoodFactsLanguage.ENGLISH,
    ];
    ProductQuery.uriRobotoffHelper = uriHelperRobotoffTest;
    await ProductQuery.setCountry(
      await UserPreferences.getUserPreferences(),
      'us',
    );
  });

  testWidgets('suggests the values of the displayed per size', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpPage(
      tester,
      per: 'serving',
      fat: '6',
    );
    await _extract(tester, <String, String>{'serving': '7', '100g': '25'});
    expect(helper.perSize, PerSize.serving);
    expect(find.text('6'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('25'), findsNothing);

    helper.perSize = PerSize.oneHundredGrams;
    await tester.pump();
    expect(find.text('7'), findsNothing);
    expect(find.text('25'), findsOneWidget);
  });

  testWidgets('switches an empty page to the only per size of the photo', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpPage(tester);
    await _extract(tester, <String, String>{'serving': '7'});
    expect(helper.perSize, PerSize.serving);
    expect(find.text('7'), findsOneWidget);
  });

  testWidgets('does not relabel a value that was just typed', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpPage(tester);
    await tester.enterText(
      find.descendant(
        of: find.byType(NutrientRow).last,
        matching: find.byType(TextFormField),
      ),
      '21',
    );
    await _extract(tester, <String, String>{'serving': '7'});
    expect(helper.perSize, PerSize.oneHundredGrams);
    expect(find.text('21'), findsOneWidget);
    expect(find.text('7'), findsNothing);
  });
}
