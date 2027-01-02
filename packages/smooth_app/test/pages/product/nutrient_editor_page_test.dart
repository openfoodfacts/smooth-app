import 'dart:convert';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrient_editor_page.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrition_page.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_facts_editor.dart';
import 'package:smooth_app/pages/text_field_helper.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/autosize_text.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

const String _longName =
    'Gesättigte Fettsäuren, davon einfach ungesättigte Fettsäuren';

final NumberFormat _format = NutritionContainerHelper.getNumberFormat('en');

NutritionContainerHelper _newHelper() => NutritionContainerHelper(
  orderedNutrients: OrderedNutrients(
    nutrients: <OrderedNutrient>[
      for (final (String id, String name) in <(String, String)>[
        ('energy-kj', 'Energy'),
        ('fat', 'Fat'),
        ('saturated-fat', _longName),
        ('iron', 'Iron'),
      ])
        OrderedNutrient(
          important: true,
          id: id,
          unit: 'g',
          displayInEditForm: true,
          name: name,
        ),
    ],
  ),
  product: _product,
);

final Product _product =
    Product(
        barcode: '1',
        images: <ProductImage>[
          ProductImage(
            field: ImageField.NUTRITION,
            language: OpenFoodFactsLanguage.ENGLISH,
            size: ImageSize.ORIGINAL,
            rev: 2,
            imgid: '1',
          ),
        ],
      )
      ..nutrition = <String, dynamic>{
        'input_sets': <Map<String, dynamic>>[
          <String, dynamic>{
            'source': 'packaging',
            'preparation': 'as_sold',
            'per': '100g',
            'unspecified_nutrients': <String>['iron'],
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
      };

Future<NutritionContainerHelper> _pumpApp(
  WidgetTester tester,
  Widget Function(NutritionContainerHelper helper) builder, {
  String theme = 'Light',
  double? textScaler,
}) async {
  tester.view.physicalSize = const Size(1080, 2424);
  tester.view.devicePixelRatio = 2.625;
  addTearDown(tester.view.reset);

  final UserPreferences userPreferences =
      await UserPreferences.getUserPreferences();
  userPreferences.setTheme(theme);
  late ProductPreferences productPreferences;
  productPreferences = ProductPreferences(
    ProductPreferencesSelection(
      setImportance: userPreferences.setImportance,
      getImportance: userPreferences.getImportance,
      notify: () => productPreferences.notifyListeners(),
    ),
  );
  await productPreferences.init(PlatformAssetBundle());
  await userPreferences.init(productPreferences);
  ProductQuery.setLanguage(null, userPreferences, languageCode: 'en');
  await ProductQuery.setCountry(userPreferences, 'fr');
  ProductQuery.setQueryType(userPreferences);

  final NutritionContainerHelper helper = _newHelper();
  final Map<Nutrient, TextEditingControllerWithHistory> controllers =
      <Nutrient, TextEditingControllerWithHistory>{};
  for (final OrderedNutrient orderedNutrient
      in helper.getDisplayableNutrients()) {
    final Nutrient nutrient = NutritionContainerHelper.getNutrient(
      orderedNutrient,
    )!;
    final num? value = helper.getValue(nutrient);
    controllers[nutrient] = TextEditingControllerWithHistory(
      text: value == null ? '' : _format.format(value),
    );
  }

  final Widget page = MultiProvider(
    providers: <SingleChildWidget>[
      ChangeNotifierProvider<NutritionContainerHelper>.value(value: helper),
      Provider<Product>.value(value: _product),
      Provider<Map<Nutrient, TextEditingControllerWithHistory>>.value(
        value: controllers,
      ),
      Provider<NumberFormat>.value(value: _format),
    ],
    child: builder(helper),
  );
  final double? scaler = textScaler;

  await tester.pumpWidget(
    MockSmoothApp(
      userPreferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(userPreferences),
      TextContrastProvider(userPreferences),
      ColorProvider(userPreferences),
      scaler == null
          ? page
          : Builder(
              builder: (BuildContext context) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(scaler)),
                child: page,
              ),
            ),
      localDatabase: MockLocalDatabase(),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
  return helper;
}

Future<NutritionContainerHelper> _pumpEditor(
  WidgetTester tester, {
  String theme = 'Light',
  int index = 1,
  double? textScaler,
}) => _pumpApp(
  tester,
  (NutritionContainerHelper helper) => NutrientEditorPage(
    nutrients: helper.getDisplayableNutrients().toList(),
    index: index,
    isLoggedInMandatory: true,
  ),
  theme: theme,
  textScaler: textScaler,
);

Future<NutritionContainerHelper> _pumpRows(WidgetTester tester) => _pumpApp(
  tester,
  (NutritionContainerHelper helper) => Builder(
    builder: (BuildContext context) {
      final Map<Nutrient, TextEditingControllerWithHistory> controllers =
          context.read<Map<Nutrient, TextEditingControllerWithHistory>>();
      final List<OrderedNutrient> nutrients = helper
          .getDisplayableNutrients()
          .toList();
      return Scaffold(
        body: Column(
          children: <Widget>[
            const NutritionUseAllExtractedValuesButton(),
            for (int i = 0; i < nutrients.length; i++)
              ChangeNotifierProvider<TextEditingControllerWithHistory>.value(
                value: controllers[getNutrient(nutrients[i])]!,
                child: NutrientRow(
                  nutritionContainer: helper,
                  orderedNutrient: nutrients[i],
                  position: i,
                  highlighted: false,
                  onEdit: () {},
                ),
              ),
          ],
        ),
      );
    },
  ),
);

Future<void> _extractFat(
  WidgetTester tester,
  NutritionContainerHelper helper, {
  String value = '12',
  String unit = 'mg',
}) => _extract(tester, helper, <String, dynamic>{
  'fat_100g': <String, String>{'value': value, 'unit': unit},
});

Future<void> _extract(
  WidgetTester tester,
  NutritionContainerHelper helper,
  Map<String, dynamic> nutrients,
) async {
  await http.runWithClient(
    () => helper.fetchRobotoffExtraction(_product),
    () => MockClient(
      (_) async => http.Response(
        jsonEncode(<String, dynamic>{
          'status': 'found',
          'count': 1,
          'insights': <Map<String, dynamic>>[
            <String, dynamic>{
              'data': <String, dynamic>{'nutrients': nutrients},
            },
          ],
        }),
        200,
      ),
    ),
  );
  await tester.pump();
}

String _rowValue(WidgetTester tester, String name) {
  final Finder row = find.ancestor(
    of: find.text(name),
    matching: find.byType(NutrientRow),
  );
  final Text value = tester
      .widgetList<Text>(find.descendant(of: row, matching: find.byType(Text)))
      .elementAt(1);
  return value.data!;
}

Finder _button(String label) => find.ancestor(
  of: find.byWidgetPredicate(
    (Widget widget) => widget is AutoSizeText && widget.text == label,
  ),
  matching: find.byType(TextButton),
);

bool? _isSelected(WidgetTester tester, String label) => tester
    .widget<Semantics>(
      find
          .ancestor(of: find.text(label), matching: find.byType(Semantics))
          .first,
    )
    .properties
    .selected;

TextField _field(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField));

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    await mockMatomo();
    OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'nutrient-test');
  });

  group('NutrientEditorPage', () {
    for (final String theme in <String>['Light', 'Dark', 'AMOLED']) {
      testWidgets(theme, (WidgetTester tester) async {
        await _pumpEditor(tester, theme: theme, index: 2);

        expect(find.bySemanticsLabel('Not on the packaging'), findsOneWidget);
        expect(_button('Fat'), findsOneWidget);
        expect(_button('Iron'), findsOneWidget);
        expect(tester, meetsGuideline(textContrastGuideline));
        expect(tester, meetsGuideline(labeledTapTargetGuideline));
      });
    }
  });

  testWidgets('Moves between nutrients and keeps the edits', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester, index: 0);
    expect(_button('Fat'), findsOneWidget);
    expect(_button('Energy'), findsNothing);

    await tester.tap(_button('Fat'));
    await tester.pump();
    expect(_field(tester).controller!.text, '0.5');
    expect(_isSelected(tester, '<'), isTrue);
    double x(Type type) => tester
        .getCenter(
          find.descendant(of: _button('Energy'), matching: find.byType(type)),
        )
        .dx;
    expect(x(icons.Chevron), lessThan(x(AutoSizeText)));
    await tester.tap(find.text('~'));
    await tester.tap(find.text('mcg/µg'));
    await tester.pump();
    expect(helper.getModifier(Nutrient.fat), NutrientModifier.approximately);
    expect(helper.getUnit(Nutrient.fat), Unit.MICRO_G);
    expect(helper.isEdited(), isTrue);

    await tester.tap(_button(_longName));
    await tester.pump();
    expect(_isSelected(tester, '='), isTrue);
    await tester.tap(_button('Fat'));
    await tester.pump();
    expect(_isSelected(tester, '~'), isTrue);
    expect(_isSelected(tester, 'mcg/µg'), isTrue);

    await tester.tap(_button(_longName));
    await tester.pump();
    await tester.tap(_button('Iron'));
    await tester.pump();
    final TextButton next = tester.widget<TextButton>(_button('Next'));
    expect(next.onPressed, isNull);
  });

  testWidgets('Two taps in the same frame move by one nutrient', (
    WidgetTester tester,
  ) async {
    await _pumpEditor(tester, index: 2);
    await tester.tap(_button('Iron'));
    await tester.tap(_button('Iron'));
    await tester.pump();
    expect(_field(tester).decoration!.labelText, 'Iron');
  });

  testWidgets('Not on the packaging disables the field and restores it', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester);

    await tester.tap(find.bySemanticsLabel('Not on the packaging'));
    await tester.pump();
    expect(_field(tester).enabled, isFalse);
    expect(_field(tester).controller!.text, '');
    expect(helper.getModifier(Nutrient.fat), NutrientModifier.remove);

    await tester.tap(find.text('='));
    await tester.pump();
    expect(_field(tester).enabled, isTrue);
    expect(_field(tester).controller!.text, '0.5');
    expect(helper.getModifier(Nutrient.fat), isNull);
  });

  testWidgets('Tapping the selected modifier again keeps the value', (
    WidgetTester tester,
  ) async {
    await _pumpEditor(tester);

    for (int i = 0; i < 2; i++) {
      await tester.tap(find.bySemanticsLabel('Not on the packaging'));
      await tester.pump();
    }
    await tester.tap(find.text('='));
    await tester.pump();
    expect(_field(tester).controller!.text, '0.5');
  });

  testWidgets('Two "not on the packaging" taps in a frame keep the value', (
    WidgetTester tester,
  ) async {
    await _pumpEditor(tester);
    await tester.tap(find.bySemanticsLabel('Not on the packaging'));
    await tester.tap(find.bySemanticsLabel('Not on the packaging'));
    await tester.pump();
    expect(_field(tester).controller!.text, '');

    await tester.tap(find.text('='));
    await tester.pump();
    expect(_field(tester).controller!.text, '0.5');
  });

  testWidgets('Submitting the value moves to the next nutrient', (
    WidgetTester tester,
  ) async {
    await _pumpEditor(tester);
    await tester.showKeyboard(find.byType(TextField));
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(_field(tester).decoration!.labelText, _longName);
  });

  testWidgets('"Use" fills in the extracted value and unit', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester);
    await _extractFat(tester, helper);
    expect(find.text('12 mg'), findsOneWidget);

    await tester.tap(find.text('Use'));
    await tester.pump();
    expect(_field(tester).controller!.text, '12');
    expect(helper.getUnit(Nutrient.fat), Unit.MILLI_G);
    expect(find.text('12 mg'), findsNothing);
  });

  testWidgets('Offers no per 100g extracted value per serving', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester);
    await _extractFat(tester, helper);
    helper.perSize = PerSize.serving;
    await tester.pump();
    expect(find.text('Use'), findsNothing);
  });

  testWidgets('An extracted value in another unit is compared by amount', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester);
    await _extractFat(tester, helper, value: '< 500', unit: 'mg');
    expect(find.text('Use'), findsNothing);

    await _extractFat(tester, helper, value: '< 0.5', unit: 'mg');
    expect(find.text('< 0.5 mg'), findsOneWidget);

    await _extractFat(tester, helper, value: '0.5', unit: 'g');
    expect(find.text('0.5 g'), findsOneWidget);
  });

  testWidgets('"Use" also sets the extracted modifier', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpEditor(tester);
    await _extractFat(tester, helper, value: '~ 0.01', unit: 'g');
    expect(find.text('~ 0.01 g'), findsOneWidget);

    await tester.tap(find.text('Use'));
    await tester.pump();
    expect(_field(tester).controller!.text, '0.01');
    expect(helper.getModifier(Nutrient.fat), NutrientModifier.approximately);
    expect(find.text('Use'), findsNothing);
  });

  testWidgets('Every modifier is visible above the keyboard', (
    WidgetTester tester,
  ) async {
    tester.view.viewInsets = const FakeViewPadding(bottom: 420.0 * 2.625);
    await _extractFat(tester, await _pumpEditor(tester));
    expect(find.text('Use'), findsOneWidget);
    final Rect viewport = tester.getRect(find.byType(SingleChildScrollView));
    for (final String label in <String>['<', '≤', '~', '=', '≥', '>']) {
      final Rect button = tester.getRect(
        find.widgetWithText(TextButton, label),
      );
      expect(button.bottom, lessThanOrEqualTo(viewport.bottom), reason: label);
    }
    expect(
      tester.getRect(find.bySemanticsLabel('Not on the packaging')).bottom,
      lessThanOrEqualTo(viewport.bottom),
    );
  });

  testWidgets('A row shows the modifier, the value and the unit', (
    WidgetTester tester,
  ) async {
    await _pumpRows(tester);
    expect(_rowValue(tester, 'Fat'), '< 0.5 g');
    expect(_rowValue(tester, 'Iron'), '-');
    expect(_rowValue(tester, 'Energy'), '');

    tester
            .element(find.widgetWithText(NutrientRow, 'Energy'))
            .read<TextEditingControllerWithHistory>()
            .text =
        'traces';
    await tester.pump();
    expect(_rowValue(tester, 'Energy'), 'traces');
  });

  testWidgets('The add button of a row uses the extracted value', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpRows(tester);
    await _extractFat(tester, helper);
    expect(find.text('12 mg'), findsOneWidget);

    await tester.tap(find.byTooltip('Add suggestion'));
    await tester.pump();
    expect(_rowValue(tester, 'Fat'), '12 mg');
    expect(find.byTooltip('Add suggestion'), findsNothing);
  });

  testWidgets('"Use all" fills in every new extracted value', (
    WidgetTester tester,
  ) async {
    const String label = 'Use all predicted values';
    final NutritionContainerHelper helper = await _pumpRows(tester);
    expect(find.text(label), findsNothing);

    await _extract(tester, helper, <String, dynamic>{
      'energy-kj_100g': <String, String>{'value': '418', 'unit': 'kj'},
      'fat_100g': <String, String>{'value': '< 0.5', 'unit': 'g'},
      'iron_100g': <String, String>{'value': '~ 12', 'unit': 'g'},
    });
    expect(find.byTooltip('Add suggestion'), findsNWidgets(2));

    await tester.tap(find.text(label));
    await tester.pump();
    expect(_rowValue(tester, 'Energy'), '418 kJ');
    expect(_rowValue(tester, 'Fat'), '< 0.5 g');
    expect(_rowValue(tester, 'Iron'), '~ 12 g');
    expect(_rowValue(tester, _longName), '');
    expect(find.byTooltip('Add suggestion'), findsNothing);
    expect(find.text(label), findsNothing);
  });

  testWidgets('"Use all" tracks every nutrient, even without a unit', (
    WidgetTester tester,
  ) async {
    final NutritionContainerHelper helper = await _pumpRows(tester);
    await _extract(tester, helper, <String, dynamic>{
      'fat_100g': <String, String>{'value': '3'},
      'iron_100g': <String, String>{'value': '12', 'unit': 'mg'},
    });
    MatomoTracker.instance.dropActions();

    await tester.tap(find.text('Use all predicted values'));
    await tester.pump();
    expect(_rowValue(tester, 'Fat'), '3 g');
    expect(
      MatomoTracker.instance.queue.map(
        (Map<String, String> event) => (event['e_n'], event['e_a']),
      ),
      <(String, String)>[
        ('robotoff nutrition insight accepted', 'fat'),
        ('robotoff nutrition insight accepted', 'iron'),
      ],
    );
  });

  testWidgets('"Use all" follows the values and the per size', (
    WidgetTester tester,
  ) async {
    final Finder button = find.text('Use all predicted values');
    final NutritionContainerHelper helper = await _pumpRows(tester);
    await _extractFat(tester, helper, value: '< 0.5', unit: 'g');
    expect(button, findsNothing);

    final TextEditingControllerWithHistory fat = tester
        .element(find.widgetWithText(NutrientRow, 'Fat'))
        .read<TextEditingControllerWithHistory>();
    fat.text = '3';
    await tester.pump();
    expect(button, findsOneWidget);

    helper.perSize = PerSize.serving;
    await tester.pump();
    expect(button, findsNothing);
  });

  testWidgets('Shows an invalid number inline', (WidgetTester tester) async {
    await _pumpEditor(tester);
    _field(tester).controller!.text = '1.2.3';
    await tester.pump();
    expect(find.text('Invalid number'), findsOneWidget);
  });

  testWidgets('Shows and hides the photo with big buttons', (
    WidgetTester tester,
  ) async {
    await _pumpEditor(tester);
    await tester.tap(find.byTooltip('Nutrition facts photo'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byTooltip('Nutrition facts photo'), findsNothing);
    expect(find.byTooltip('Close'), findsOneWidget);
    for (final String tooltip in <String>[
      'Close',
      'Zoom in and out by pinching the screen',
    ]) {
      final Size size = tester.getSize(find.byTooltip(tooltip));
      expect(size.width, greaterThanOrEqualTo(48.0), reason: tooltip);
      expect(size.height, greaterThanOrEqualTo(48.0), reason: tooltip);
    }
  });

  group('No overflow with a long name', () {
    for (final double scaler in <double>[1.3, 2.0]) {
      for (final int index in <int>[1, 2]) {
        testWidgets('on nutrient $index at a text scale of $scaler', (
          WidgetTester tester,
        ) async {
          await _pumpEditor(tester, index: index, textScaler: scaler);
          expect(tester.takeException(), isNull);
          // The name is ellipsized on one line in the title and the field label.
          for (final RenderParagraph paragraph
              in tester.renderObjectList<RenderParagraph>(
                find.byType(RichText),
              )) {
            final String text = paragraph.text.toPlainText();
            if (text != _longName) {
              expect(paragraph.didExceedMaxLines, isFalse, reason: text);
            }
          }
        });
      }
    }
  });

  group('The suggestion stays on one line above the keyboard', () {
    for (final double scaler in <double>[1.3, 2.0]) {
      testWidgets('at a text scale of $scaler', (WidgetTester tester) async {
        tester.view.viewInsets = const FakeViewPadding(bottom: 420.0 * 2.625);
        final NutritionContainerHelper helper = await _pumpEditor(
          tester,
          textScaler: scaler,
        );
        await _extractFat(tester, helper, value: '< 0.01', unit: 'g');
        expect(tester.takeException(), isNull);
        final RenderParagraph paragraph = tester.renderObject(
          find.text('< 0.01 g'),
        );
        expect(
          paragraph.size.width,
          greaterThanOrEqualTo(
            paragraph.getMaxIntrinsicWidth(double.infinity) - 0.01,
          ),
        );
      });
    }
  });
}
