import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/crop_parameters.dart';
import 'package:smooth_app/pages/locations/location_map_page.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';
import 'package:smooth_app/pages/locations/search_location_preloaded_item.dart';
import 'package:smooth_app/pages/prices/price_amount_field.dart';
import 'package:smooth_app/pages/prices/price_location_card.dart';
import 'package:smooth_app/pages/prices/price_meta_product.dart';
import 'package:smooth_app/pages/prices/price_model.dart';
import 'package:smooth_app/pages/prices/product_price_add_page.dart';
import 'package:smooth_app/pages/search/search_page.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_menu_button.dart';
import 'package:smooth_app/widgets/smooth_view_padding.dart';
import 'package:sqflite/sqflite.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';
import '../../tests_utils/path_provider_mock.dart';

const OsmLocation _selectedShop = OsmLocation(
  osmId: 1,
  osmType: LocationOSMType.node,
  longitude: 2.35,
  latitude: 48.85,
  name: 'Selected shop',
);

const OsmLocation _otherShop = OsmLocation(
  osmId: 2,
  osmType: LocationOSMType.node,
  longitude: 2.36,
  latitude: 48.86,
  name: 'Other shop',
);

const OsmLocation _resultShop = OsmLocation(
  osmId: 3,
  osmType: LocationOSMType.node,
  longitude: 2.37,
  latitude: 48.87,
  name: 'Result shop',
);

/// The map tile cache needs one more path than the common mock provides.
class _PathProvider extends MockedPathProviderPlatform {
  @override
  Future<String?> getApplicationCachePath() async => Directory.systemTemp.path;
}

/// Location history with [_otherShop] only.
class _FakeDatabase extends Fake implements Database {
  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async => <Map<String, Object?>>[
    <String, Object?>{
      'osm_id': _otherShop.osmId,
      'osm_type': _otherShop.osmType.offTag,
      'longitude': _otherShop.longitude,
      'latitude': _otherShop.latitude,
      'name': _otherShop.name,
    },
  ];

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async => 1;
}

class _LocalDatabase extends MockLocalDatabase {
  final Database _database = _FakeDatabase();

  @override
  Database get database => _database;
}

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final UserPreferences preferences =
      await UserPreferences.getUserPreferences();
  final ProductPreferences productPreferences = ProductPreferences(
    ProductPreferencesSelection(
      setImportance: preferences.setImportance,
      getImportance: preferences.getImportance,
      notify: () {},
    ),
  );

  await tester.pumpWidget(
    // Above the app, as in main.dart: the bottom sheets need it.
    SmoothViewPadding(
      child: MockSmoothApp(
        preferences,
        UserManagementProvider(),
        productPreferences,
        ThemeProvider(preferences),
        TextContrastProvider(preferences),
        ColorProvider(preferences),
        const Scaffold(body: Text('Home')),
        localDatabase: _LocalDatabase(),
      ),
    ),
  );
}

NavigatorState _navigator(WidgetTester tester) =>
    tester.state<NavigatorState>(find.byType(Navigator).first);

Future<PriceModel> _pushPricePage(WidgetTester tester) async {
  final PriceModel model = PriceModel(
    proofType: ProofType.receipt,
    currency: Currency.EUR,
    multipleProducts: false,
    initialProduct: PriceMetaProduct.category(
      categoryName: 'Apples',
      originNames: <String>[],
      language: OpenFoodFactsLanguage.ENGLISH,
    ),
  );
  addTearDown(model.dispose);
  model.location = _selectedShop;
  model.cropParameters = CropParameters.asIs(File('receipt.jpg'));

  unawaited(
    _navigator(tester).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => ProductPriceAddPage(model),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return model;
}

/// Finds a header button of the location card by its icon.
Finder _cardButton(Type icon) => find.descendant(
  of: find.byType(PriceLocationCard),
  matching: find.ancestor(
    of: find.byType(icon),
    matching: find.byType(SmoothCardHeaderButton),
  ),
);

Future<void> _openMapFromMenu(WidgetTester tester) async {
  await tester.tap(find.byType(SmoothRoundMenuButton));
  await tester.pumpAndSettle();
  final AppLocalizations appLocalizations = AppLocalizations.of(
    tester.element(find.byType(SmoothRoundMenuButton)),
  );
  await tester.tap(find.text(appLocalizations.prices_location_open_map));
  await tester.pumpAndSettle();
  expect(find.byType(LocationMapPage), findsOneWidget);
}

Future<void> _confirmMap(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(LocationMapPage),
      matching: find.byType(icons.Check),
    ),
  );
  await tester.pumpAndSettle();
}

/// Lets the delayed future of the map attribution popup complete.
Future<void> _flushMapTimer(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 5));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    PathProviderPlatform.instance = _PathProvider();
    // In memory, for the search history and the favorite shops.
    await Hive.openBox<List<String>>('stringList', bytes: Uint8List(0));
  });

  tearDownAll(Hive.close);

  testWidgets('confirming the map keeps the price form and its data', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final PriceModel model = await _pushPricePage(tester);
    final State<ProductPriceAddPage> state = tester.state(
      find.byType(ProductPriceAddPage),
    );
    await tester.enterText(
      find.descendant(
        of: find.byType(PriceAmountField),
        matching: find.byType(EditableText),
      ),
      '12.50',
    );
    final CropParameters? receipt = model.cropParameters;

    await tester.tap(_cardButton(icons.Map));
    await tester.pumpAndSettle();
    expect(find.byType(LocationMapPage), findsOneWidget);
    await _confirmMap(tester);

    expect(find.byType(LocationMapPage), findsNothing);
    expect(find.byType(ProductPriceAddPage), findsOneWidget);
    expect(tester.state(find.byType(ProductPriceAddPage)), same(state));
    expect(find.text('12.50'), findsOneWidget);
    expect(model.elementAt(0).paidPrice, '12.50');
    expect(model.location, same(_selectedShop));
    expect(model.cropParameters, same(receipt));
    await _flushMapTimer(tester);
  });

  testWidgets('confirming the map from the history selects the shop', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final PriceModel model = await _pushPricePage(tester);

    await tester.tap(_cardButton(icons.Edit));
    await tester.pumpAndSettle();
    await _openMapFromMenu(tester);
    await _confirmMap(tester);

    expect(find.byType(LocationMapPage), findsNothing);
    expect(find.byType(SearchPage), findsNothing);
    expect(find.byType(ProductPriceAddPage), findsOneWidget);
    expect(model.location?.osmId, _otherShop.osmId);
    await _flushMapTimer(tester);
  });

  testWidgets('confirming the map from search results closes them too', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final PriceModel model = await _pushPricePage(tester);

    await tester.tap(_cardButton(icons.Edit));
    await tester.pumpAndSettle();
    // Stands in for LocationQueryPage, which needs the network.
    unawaited(
      Navigator.of(tester.element(find.byType(SearchPage))).push(
        MaterialPageRoute<void>(
          builder: (BuildContext _) => Scaffold(
            body: Builder(
              builder: (BuildContext context) => SearchLocationPreloadedItem(
                _resultShop,
                popFirst: true,
              ).getWidget(context),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _openMapFromMenu(tester);
    await _confirmMap(tester);

    expect(find.byType(LocationMapPage), findsNothing);
    expect(find.byType(SmoothRoundMenuButton), findsNothing);
    expect(find.byType(SearchPage), findsNothing);
    expect(find.byType(ProductPriceAddPage), findsOneWidget);
    expect(model.location, same(_resultShop));
    await _flushMapTimer(tester);
  });

  testWidgets('the shop card buttons have their own tooltips', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    await _pushPricePage(tester);
    final AppLocalizations appLocalizations = AppLocalizations.of(
      tester.element(find.byType(PriceLocationCard)),
    );

    expect(
      find.byTooltip(appLocalizations.prices_location_open_map),
      findsOneWidget,
    );
    expect(
      find.byTooltip(appLocalizations.prices_location_edit),
      findsOneWidget,
    );
  });
}
