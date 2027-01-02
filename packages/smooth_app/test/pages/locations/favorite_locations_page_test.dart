import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:rive/rive.dart' as rive;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/dao_osm_location.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/buttons/smooth_large_button_with_icon.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/locations/favorite_location_helper.dart';
import 'package:smooth_app/pages/locations/favorite_locations_page.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';
import 'package:smooth_app/pages/preferences/lazy_counter.dart';
import 'package:smooth_app/pages/preferences_v2/roots/preferences_root.dart';
import 'package:smooth_app/pages/preferences_v2/roots/prices_root.dart';
import 'package:smooth_app/pages/prices/price_location_card.dart';
import 'package:smooth_app/pages/prices/price_model.dart';
import 'package:smooth_app/pages/search/search_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_menu_button.dart';
import 'package:smooth_app/widgets/smooth_view_padding.dart';

import '../../tests_utils/favorite_locations_test_database.dart';
import '../../tests_utils/mocks.dart';

const OsmLocation _store = OsmLocation(
  osmId: 123,
  osmType: LocationOSMType.node,
  longitude: 2.3,
  latitude: 48.8,
  name: 'Local store',
  city: 'Paris',
);

const OsmLocation _recentStore = OsmLocation(
  osmId: 456,
  osmType: LocationOSMType.node,
  longitude: 2.4,
  latitude: 48.9,
  name: 'Recent store',
);

MockClient _mockLocationSearch() => MockClient((http.Request request) async {
  expect(request.url.host, 'photon.komoot.io');
  return http.Response(
    jsonEncode(<String, Object>{
      'type': 'FeatureCollection',
      'features': <Object>[
        <String, Object>{
          'geometry': <String, Object>{
            'type': 'Point',
            'coordinates': <double>[_store.longitude, _store.latitude],
          },
          'properties': <String, Object>{
            'osm_type': 'N',
            'osm_id': _store.osmId,
            'name': _store.name!,
            'city': _store.city!,
          },
        },
      ],
    }),
    200,
  );
});

class _UnavailableAnimations extends Mock implements rive.FileLoader {
  @override
  Future<rive.File> file() async =>
      throw Exception('Animations disabled in tests');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FavoriteLocationsTestStorage storage;
  late UserPreferences preferences;
  late ThemeProvider theme;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    preferences = await UserPreferences.getUserPreferences();
    theme = ThemeProvider(preferences);
    await ProductQuery.setCountry(preferences, 'fr');
    ProductQuery.setLanguage(null, preferences, languageCode: 'en');
    await mockMatomo();
    await const LazyCounterPrices(
      null,
    ).setLocalCount(100, preferences, notify: false);
  });

  setUp(() async {
    storage = FavoriteLocationsTestStorage();
    await storage.init(inMemory: true);
  });

  tearDown(() => storage.delete());

  Future<void> settleStorage(WidgetTester tester) async {
    await tester.runAsync(() async {
      await storage.localDatabase.database.rawQuery('SELECT 1');
      await Hive.box<List<String>>('stringList').flush();
    });
    await tester.pumpAndSettle();
  }

  Future<void> pumpPage(
    WidgetTester tester, {
    Widget child = const FavoriteLocationsPage(),
  }) async {
    final GoRouter router = GoRouter(
      routes: <RouteBase>[GoRoute(path: '/', builder: (_, _) => child)],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: <SingleChildWidget>[
          Provider<rive.FileLoader>(create: (_) => _UnavailableAnimations()),
          ChangeNotifierProvider<LocalDatabase>.value(
            value: storage.localDatabase,
          ),
          ChangeNotifierProvider<UserPreferences>.value(value: preferences),
          ChangeNotifierProvider<ThemeProvider>.value(value: theme),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          builder: (_, Widget? child) => SmoothViewPadding(child: child!),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          theme: SmoothTheme.getThemeData(
            Brightness.light,
            theme,
            () => ColorProvider(preferences),
            () => TextContrastProvider(preferences),
          ),
        ),
      ),
    );
    await settleStorage(tester);
  }

  testWidgets('Open Prices settings opens favorite stores without signing in', (
    WidgetTester tester,
  ) async {
    OpenFoodAPIConfiguration.globalUser = null;
    await pumpPage(
      tester,
      child: ChangeNotifierProvider<PreferencesRootSearchController>(
        create: (_) => PreferencesRootSearchController(),
        child: const PricesRoot(title: 'Open Prices'),
      ),
    );
    await tester.tap(find.text('Favorite stores'));
    await settleStorage(tester);
    expect(find.byType(FavoriteLocationsPage), findsOneWidget);
    expect(find.textContaining('No favorite stores yet.'), findsOneWidget);
  });

  testWidgets('empty state offers store search and cancellation adds nothing', (
    WidgetTester tester,
  ) async {
    await DaoOsmLocation(storage.localDatabase).put(_store);
    await pumpPage(tester);
    expect(find.textContaining('No favorite stores yet.'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await settleStorage(tester);
    expect(find.byType(SearchPage), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No favorite stores yet.'), findsOneWidget);
    expect(
      await FavoriteLocationHelper().getFavorites(storage.localDatabase),
      isEmpty,
    );
  });

  testWidgets('two add presses before a rebuild open only one search', (
    WidgetTester tester,
  ) async {
    await pumpPage(tester);
    final FloatingActionButton add = tester.widget(
      find.byType(FloatingActionButton),
    );
    add.onPressed!();
    add.onPressed!();
    await settleStorage(tester);
    expect(find.byType(SearchPage, skipOffstage: false), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settleStorage(tester);
    expect(find.byType(FavoriteLocationsPage), findsOneWidget);
  });

  testWidgets(
    'selecting a recent store adds it once and removal keeps history',
    (WidgetTester tester) async {
      await DaoOsmLocation(storage.localDatabase).put(_store);
      await pumpPage(tester);

      for (int i = 0; i < 2; i++) {
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        await tester.tap(find.text(_store.name!));
        await settleStorage(tester);
        expect(find.text(_store.name!), findsOneWidget);
        expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      }

      await tester.tap(find.byTooltip('Remove from favorites'));
      await settleStorage(tester);
      expect(find.text(_store.name!), findsOneWidget);
      expect(find.byTooltip('Add to favorites'), findsOneWidget);
      expect(
        FavoriteLocationHelper().isFavorite(storage.localDatabase, _store),
        isFalse,
      );
      await tester.tap(find.byTooltip('Add to favorites'));
      await settleStorage(tester);
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      expect(
        FavoriteLocationHelper().isFavorite(storage.localDatabase, _store),
        isTrue,
      );
      expect(
        await DaoOsmLocation(storage.localDatabase).getAll(),
        hasLength(1),
      );
    },
  );

  testWidgets('search result selection persists store details and favorite', (
    WidgetTester tester,
  ) async {
    await http.runWithClient(
      () async {
        await pumpPage(tester);
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        await tester.enterText(find.byType(TextField), 'Local store Paris');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(find.text(_store.name!), findsOneWidget);

        await tester.tap(find.text(_store.name!));
        await settleStorage(tester);
        expect(find.byType(FavoriteLocationsPage), findsOneWidget);
        expect(find.byType(SearchPage), findsNothing);
        expect(find.text(_store.name!), findsOneWidget);
        expect(
          FavoriteLocationHelper().isFavorite(storage.localDatabase, _store),
          isTrue,
        );
        expect(
          await DaoOsmLocation(storage.localDatabase).getAll(),
          isEmpty,
        );
      },
      _mockLocationSearch,
    );
  });

  testWidgets(
    'missing details are hidden without deleting saved keys',
    (
      WidgetTester tester,
    ) async {
      final DaoStringList dao = DaoStringList(storage.localDatabase);
      const String orphan = 'LocationOSMType.node-123';
      const String recentKey = 'LocationOSMType.node-456';
      await dao.add(DaoStringList.keyPriceStores, orphan);
      await dao.add(DaoStringList.keyPriceStores, 'unrecognized-key');
      await pumpPage(tester);
      expect(find.textContaining('No favorite stores yet.'), findsOneWidget);
      expect(find.text('Remove unavailable favorites'), findsNothing);
      await FavoriteLocationHelper().setFavorite(
        storage.localDatabase,
        _recentStore,
        true,
      );
      await tester.tap(find.byType(FloatingActionButton));
      await settleStorage(tester);
      await tester.tap(find.byTooltip('Close'));
      await settleStorage(tester);
      expect(find.byType(ListTile), findsOneWidget);
      expect(find.text(_recentStore.name!), findsOneWidget);
      expect(find.text('Remove unavailable favorites'), findsNothing);
      expect(dao.getAll(DaoStringList.keyPriceStores), <String>[
        orphan,
        'unrecognized-key',
        recentKey,
      ]);
    },
  );

  testWidgets('back from live search refreshes the open picker', (
    WidgetTester tester,
  ) async {
    final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
    await dao.put(_recentStore);
    await http.runWithClient(() async {
      await pumpPage(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await settleStorage(tester);
      final State<SearchPage> picker = tester.state(find.byType(SearchPage));
      final Object helper = picker.widget.searchHelper;
      await tester.enterText(find.byType(TextField), 'Local store Paris');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Add to favorites'));
      await tester.tap(find.byTooltip('Back'));
      await settleStorage(tester);

      expect(tester.state(find.byType(SearchPage)), same(picker));
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      tester.binding.buildOwner!.reassemble(tester.binding.rootElement!);
      await tester.pumpAndSettle();
      expect(picker.widget.searchHelper, same(helper));
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text(_store.name!)).dy,
        lessThan(tester.getTopLeft(find.text(_recentStore.name!)).dy),
      );
      expect(await dao.hasHistory(_store), isFalse);
    }, _mockLocationSearch);
  });

  testWidgets(
    'live search refresh retains an unpinned row until the picker reopens',
    (WidgetTester tester) async {
      final FavoriteLocationHelper helper = FavoriteLocationHelper();
      await helper.setFavorite(storage.localDatabase, _store, true);
      await http.runWithClient(() async {
        await pumpPage(tester);
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        await tester.tap(find.byTooltip('Remove from favorites'));
        await settleStorage(tester);
        expect(find.byTooltip('Add to favorites'), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'Local store Paris');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(find.text(_store.name!), findsOneWidget);
        await tester.tap(find.byTooltip('Back'));
        await settleStorage(tester);
        expect(find.text(_store.name!), findsOneWidget);
        await tester.tap(find.byTooltip('Add to favorites'));
        await settleStorage(tester);
        expect(find.byTooltip('Remove from favorites'), findsOneWidget);
        expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
        await tester.tap(find.byTooltip('Remove from favorites'));
        await settleStorage(tester);
        await tester.tap(find.byTooltip('Close'));
        await settleStorage(tester);
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        expect(find.byType(SearchPage), findsOneWidget);
        expect(find.text(_store.name!), findsNothing);
        expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
      }, _mockLocationSearch);
    },
  );

  testWidgets(
    'failed live search refresh keeps the picker and shows an error',
    (
      WidgetTester tester,
    ) async {
      await DaoOsmLocation(storage.localDatabase).put(_recentStore);
      await http.runWithClient(() async {
        await pumpPage(tester);
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        final State<SearchPage> picker = tester.state(find.byType(SearchPage));
        await tester.enterText(find.byType(TextField), 'Local store Paris');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(find.text(_store.name!), findsOneWidget);

        // Fail the refresh query in this test's isolated database.
        await storage.localDatabase.database.execute('DROP TABLE osm_location');
        await tester.tap(find.byTooltip('Back'));
        await settleStorage(tester);

        expect(tester.takeException(), isNull);
        expect(tester.state(find.byType(SearchPage)), same(picker));
        expect(find.text(_recentStore.name!), findsOneWidget);
        expect(
          find.widgetWithText(SnackBar, 'Something went wrong'),
          findsOneWidget,
        );
      }, _mockLocationSearch);
    },
  );

  testWidgets('rapid toggles keep the picker row while a write is pending', (
    WidgetTester tester,
  ) async {
    final FavoriteLocationHelper helper = FavoriteLocationHelper();
    await helper.setFavorite(storage.localDatabase, _store, true);
    await pumpPage(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await settleStorage(tester);

    // Block SQLite while the heart is toggled back on.
    final Completer<void> release = Completer<void>();
    final Future<void> lock = storage.localDatabase.database.transaction(
      (_) => release.future,
    );
    try {
      await tester.tap(find.byTooltip('Remove from favorites'));
      await tester.pump();
      expect(helper.isFavorite(storage.localDatabase, _store), isFalse);
      await tester.tap(find.byTooltip('Add to favorites'));
      await tester.tap(find.byTooltip('Add to favorites'));
      await tester.tap(find.byTooltip('Add to favorites'));
    } finally {
      release.complete();
      await lock;
    }
    await settleStorage(tester);

    expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
    expect(find.text(_store.name!), findsOneWidget);
    expect(find.byTooltip('Remove from favorites'), findsOneWidget);
    expect(
      await DaoOsmLocation(storage.localDatabase).hasHistory(_store),
      isFalse,
    );
  });

  testWidgets('menu keeps safe actions when history cannot be read', (
    WidgetTester tester,
  ) async {
    await DaoOsmLocation(storage.localDatabase).put(_store);
    await pumpPage(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await settleStorage(tester);
    await storage.localDatabase.database.execute('DROP TABLE osm_location');

    await tester.tap(find.byType(SmoothRoundMenuButton));
    await settleStorage(tester);
    expect(find.text('Remove from history'), findsNothing);
    expect(find.text('Select this shop'), findsOneWidget);
    expect(find.text('Add to favorites'), findsOneWidget);
    expect(find.text('View the shop on the map'), findsOneWidget);
  });

  testWidgets(
    'unfavoriting needs no SQL read and a failed page refresh reports an error',
    (
      WidgetTester tester,
    ) async {
      final FavoriteLocationHelper helper = FavoriteLocationHelper();
      await helper.setFavorite(storage.localDatabase, _store, true);
      await pumpPage(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await settleStorage(tester);
      await storage.localDatabase.database.execute('DROP TABLE osm_location');

      await tester.tap(find.byTooltip('Remove from favorites'));
      await settleStorage(tester);
      expect(helper.isFavorite(storage.localDatabase, _store), isFalse);
      expect(find.text(_store.name!), findsOneWidget);
      expect(find.byTooltip('Add to favorites'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      await tester.tap(find.byTooltip('Close'));
      await settleStorage(tester);
      expect(find.text(_store.name!), findsOneWidget);
      expect(
        find.widgetWithText(SnackBar, 'Something went wrong'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'picker keeps unpinned rows in history order until explicit deletion',
    (
      WidgetTester tester,
    ) async {
      final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
      await dao.put(_recentStore);
      final FavoriteLocationHelper helper = FavoriteLocationHelper();
      await helper.setFavorite(storage.localDatabase, _store, true);
      await helper.setFavorite(storage.localDatabase, _recentStore, true);

      await pumpPage(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await settleStorage(tester);
      expect(find.text(_store.name!), findsOneWidget);

      // Remove the recent store from favorites using the menu.
      await tester.tap(find.byType(SmoothRoundMenuButton).first);
      await settleStorage(tester);
      await tester.tap(find.text('Remove from favorites'));
      await settleStorage(tester);
      expect(find.text(_recentStore.name!), findsOneWidget);
      expect(find.byTooltip('Add to favorites'), findsOneWidget);
      expect(await dao.hasHistory(_recentStore), isTrue);

      await tester.tap(find.byTooltip('Remove from favorites'));
      await settleStorage(tester);
      expect(find.byTooltip('Add to favorites'), findsNWidgets(2));
      expect(
        tester.getTopLeft(find.text(_recentStore.name!)).dy,
        lessThan(tester.getTopLeft(find.text(_store.name!)).dy),
      );
      await tester.tap(find.byTooltip('Add to favorites').last);
      await settleStorage(tester);
      expect(
        tester.getTopLeft(find.text(_store.name!)).dy,
        lessThan(tester.getTopLeft(find.text(_recentStore.name!)).dy),
      );
      await tester.tap(find.byTooltip('Remove from favorites'));
      await settleStorage(tester);
      await tester.tap(find.byType(SmoothRoundMenuButton).first);
      await settleStorage(tester);
      await tester.tap(find.text('Remove from history'));
      await settleStorage(tester);
      expect(find.text(_recentStore.name!), findsNothing);
      expect(find.text(_store.name!), findsOneWidget);
      expect(await dao.getAll(), isEmpty);
      expect(await dao.hasHistory(_store), isFalse);
      expect(helper.isFavorite(storage.localDatabase, _store), isFalse);
    },
  );

  testWidgets(
    'closing search synchronizes both heart states and retains the row',
    (
      WidgetTester tester,
    ) async {
      await DaoOsmLocation(storage.localDatabase).put(_store);
      await pumpPage(tester);
      for (final bool add in <bool>[true, false]) {
        await tester.tap(find.byType(FloatingActionButton));
        await settleStorage(tester);
        await tester.tap(
          find.byTooltip(add ? 'Add to favorites' : 'Remove from favorites'),
        );
        await settleStorage(tester);
        await tester.tap(find.byTooltip('Close'));
        await settleStorage(tester);
        expect(find.text(_store.name!), findsOneWidget);
        expect(
          find.byTooltip(add ? 'Remove from favorites' : 'Add to favorites'),
          findsOneWidget,
        );
      }
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      await pumpPage(tester);
      expect(find.text(_store.name!), findsNothing);
    },
  );

  testWidgets(
    'picker clears history for a favorite and then hides the remove action',
    (
      WidgetTester tester,
    ) async {
      final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
      await dao.put(_store);
      await FavoriteLocationHelper().setFavorite(
        storage.localDatabase,
        _store,
        true,
      );
      await pumpPage(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await settleStorage(tester);
      final Finder menu = find.byType(SmoothRoundMenuButton);

      await tester.tap(menu);
      await settleStorage(tester);
      await tester.tap(find.text('Remove from history'));
      await settleStorage(tester);
      expect(find.text(_store.name!), findsOneWidget);
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      expect(await dao.getAll(), isEmpty);

      await tester.tap(menu);
      await settleStorage(tester);
      expect(find.text('Remove from favorites'), findsOneWidget);
      expect(find.text('Remove from history'), findsNothing);
    },
  );

  testWidgets('stores added from settings are available in the price picker', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(
      () => FavoriteLocationHelper().setFavorite(
        storage.localDatabase,
        _store,
        true,
      ),
    );
    final PriceModel priceModel = PriceModel(
      proofType: ProofType.priceTag,
      currency: Currency.EUR,
      multipleProducts: false,
    );
    OsmLocation? selected;
    await pumpPage(
      tester,
      child: ChangeNotifierProvider<PriceModel>.value(
        value: priceModel,
        child: Scaffold(
          body: PriceLocationCard(
            onLocationChanged: (OsmLocation location) => selected = location,
          ),
        ),
      ),
    );
    expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    await tester.tap(find.byType(SmoothLargeButtonWithIcon));
    await settleStorage(tester);
    expect(find.text(_store.name!), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settleStorage(tester);
    expect(selected, isNull);
    expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);

    await tester.tap(find.byType(SmoothLargeButtonWithIcon));
    await settleStorage(tester);
    await tester.tap(find.text(_store.name!));
    await settleStorage(tester);
    expect(selected?.osmId, _store.osmId);
    expect(selected?.osmType, _store.osmType);
    expect(
      (await DaoOsmLocation(storage.localDatabase).getAll()).single.name,
      _store.name,
    );
    priceModel.dispose();
  });
}
