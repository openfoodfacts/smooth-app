import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/dao_transient_operation.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/pages/product/add_new_product/add_new_product_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/v2/smooth_leading_button.dart';
import 'package:smooth_app/widgets/will_pop_scope.dart';

import '../../tests_utils/mocks.dart';

class _InMemoryUpToDateProductProvider extends UpToDateProductProvider {
  _InMemoryUpToDateProductProvider(super.localDatabase);

  int _counter = 0;
  final Map<String, int> _ids = <String, int>{};
  final Map<String, Product> _downloaded = <String, Product>{};
  final Map<String, Product> _changes = <String, Product>{};

  @override
  int getLastChangeId(String barcode) => _ids[barcode] ?? 0;

  @override
  void setLatestDownloadedProduct(Product product, {bool notify = true}) {
    _downloaded[product.barcode!] = product;
    if (notify) {
      localDatabase.notifyListeners();
    }
  }

  @override
  Product getLocalUpToDate(Product initialProduct) {
    final String barcode = initialProduct.barcode!;
    return _changes[barcode] ?? _downloaded[barcode] ?? initialProduct;
  }

  @override
  Future<void> addChange(String key, Product minimalistProduct) async {
    final String barcode = minimalistProduct.barcode!;
    _ids[barcode] = ++_counter;
    _changes[barcode] = minimalistProduct;
    localDatabase.notifyListeners();
  }

  @override
  bool hasPendingChanges(String barcode) => _changes.containsKey(barcode);

  @override
  Iterable<TransientOperation>? getSortedChangeOperations(String barcode) =>
      null;
}

class _LocalDatabase extends ChangeNotifier with Mock implements LocalDatabase {
  _LocalDatabase() {
    _upToDate = _InMemoryUpToDateProductProvider(this);
    _upToDateProductList = UpToDateProductListProvider(this);
  }

  late final _InMemoryUpToDateProductProvider _upToDate;
  late final UpToDateProductListProvider _upToDateProductList;
  final Map<String, int?> _daoInt = <String, int?>{};

  @override
  UpToDateProductProvider get upToDate => _upToDate;

  @override
  UpToDateProductListProvider get upToDateProductList => _upToDateProductList;

  @override
  List<String> getAllTaskIds(String key) => <String>[];

  @override
  int? daoIntGet(String key) => _daoInt[key];

  @override
  Future<void> daoIntPut(String key, int? value) async => _daoInt[key] = value;
}

void main() {
  const String barcode = '2005341163931';

  late UserPreferences userPreferences;
  late ProductPreferences productPreferences;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    userPreferences = await UserPreferences.getUserPreferences();
    productPreferences = ProductPreferences(
      ProductPreferencesSelection(
        setImportance: userPreferences.setImportance,
        getImportance: userPreferences.getImportance,
        notify: () => productPreferences.notifyListeners(),
      ),
    );
    await productPreferences.init(PlatformAssetBundle());
    await userPreferences.init(productPreferences);
    await ProductQuery.setCountry(userPreferences, 'fr');
    ProductQuery.setQueryType(userPreferences);
    await mockMatomo();
  });

  Future<Directory> initHive() async {
    final Directory hiveDir = await Directory.systemTemp.createTemp(
      'add_product_result_',
    );
    Hive.init(hiveDir.path);
    final DaoProductList daoProductList = DaoProductList(_LocalDatabase());
    daoProductList.registerAdapter();
    await daoProductList.init();
    return hiveDir;
  }

  Future<void> disposeHive(Directory hiveDir) async {
    await Hive.close();
    Hive.resetAdapters();
    if (hiveDir.existsSync()) {
      await hiveDir.delete(recursive: true);
    }
  }

  Widget wrapRouter(GoRouter router, LocalDatabase localDatabase) {
    final ThemeProvider themeProvider = ThemeProvider(userPreferences);
    final ColorProvider colorProvider = ColorProvider(userPreferences);
    final TextContrastProvider textContrastProvider = TextContrastProvider(
      userPreferences,
    );
    final ThemeData themeData = SmoothTheme.getThemeData(
      Brightness.light,
      themeProvider,
      () => colorProvider,
      () => textContrastProvider,
    );

    return MultiProvider(
      providers: <ChangeNotifierProvider<ChangeNotifier>>[
        ChangeNotifierProvider<UserPreferences>.value(value: userPreferences),
        ChangeNotifierProvider<ProductPreferences>.value(
          value: productPreferences,
        ),
        ChangeNotifierProvider<UserManagementProvider>(
          create: (_) => UserManagementProvider(),
        ),
        ChangeNotifierProvider<LocalDatabase>.value(value: localDatabase),
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<ColorProvider>.value(value: colorProvider),
        ChangeNotifierProvider<TextContrastProvider>.value(
          value: textContrastProvider,
        ),
      ],
      child: MaterialApp.router(
        localizationsDelegates: appLocalizationsDelegates,
        theme: themeData,
        routerConfig: router,
      ),
    );
  }

  group('AddNewProductPage pop result', () {
    testWidgets(
      'returns false when closed without saving changes, even if an incomplete product was already cached',
      (WidgetTester tester) async {
        final Directory hiveDir = (await tester.runAsync(initHive))!;
        try {
          final _LocalDatabase localDatabase = _LocalDatabase();
          localDatabase.upToDate.setLatestDownloadedProduct(
            Product(barcode: barcode, productName: 'Incomplete product')
              ..productType = ProductType.food,
            notify: false,
          );

          bool? creatorResult;
          final GoRouter router = GoRouter(
            routes: <RouteBase>[
              GoRoute(
                path: '/',
                builder: (BuildContext context, GoRouterState state) =>
                    Scaffold(
                      body: TextButton(
                        onPressed: () async {
                          creatorResult = await GoRouter.of(
                            context,
                          ).push<bool>('/creator');
                        },
                        child: const Text('open'),
                      ),
                    ),
              ),
              GoRoute(
                path: '/creator',
                builder: (BuildContext context, GoRouterState state) =>
                    AddNewProductPage.fromBarcode(barcode),
              ),
            ],
          );

          await tester.pumpWidget(wrapRouter(router, localDatabase));
          await tester.pumpAndSettle();

          await tester.tap(find.text('open'));
          await tester.runAsync(() async {
            await tester.pump();
            await Future<void>.delayed(const Duration(milliseconds: 100));
          });
          await tester.pumpAndSettle();

          await tester.tap(find.byType(SmoothLeadingButton));
          await tester.pump(const Duration(milliseconds: 50));
          await tester.pumpAndSettle();

          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          expect(creatorResult, isFalse);
        } finally {
          await tester.runAsync(() => disposeHive(hiveDir));
        }
      },
    );

    testWidgets(
      'returns true when a local user change was saved during the visit',
      (WidgetTester tester) async {
        final Directory hiveDir = (await tester.runAsync(initHive))!;
        try {
          final _LocalDatabase localDatabase = _LocalDatabase();
          bool? creatorResult;
          final GoRouter router = GoRouter(
            routes: <RouteBase>[
              GoRoute(
                path: '/',
                builder: (BuildContext context, GoRouterState state) =>
                    Scaffold(
                      body: TextButton(
                        onPressed: () async {
                          creatorResult = await GoRouter.of(
                            context,
                          ).push<bool>('/creator');
                        },
                        child: const Text('open'),
                      ),
                    ),
              ),
              GoRoute(
                path: '/creator',
                builder: (BuildContext context, GoRouterState state) =>
                    AddNewProductPage.fromBarcode(barcode),
              ),
            ],
          );

          await tester.pumpWidget(wrapRouter(router, localDatabase));
          await tester.pumpAndSettle();

          await tester.tap(find.text('open'));
          await tester.runAsync(() async {
            await tester.pump();
            await Future<void>.delayed(const Duration(milliseconds: 100));
          });
          await tester.pumpAndSettle();

          await tester.runAsync(() async {
            await localDatabase.upToDate.addChange(
              'DETAILS;1',
              Product(barcode: barcode, productName: 'New Product')
                ..productType = ProductType.food,
            );
            await tester.pump();
            await Future<void>.delayed(const Duration(milliseconds: 200));
          });
          await tester.pumpAndSettle();

          await tester.tap(find.byType(SmoothLeadingButton));
          await tester.pump(const Duration(milliseconds: 50));
          await tester.pumpAndSettle();

          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 200)),
          );
          expect(creatorResult, isTrue);
        } finally {
          await tester.runAsync(() => disposeHive(hiveDir));
        }
      },
    );

    testWidgets(
      'GoRouter.push<bool> receives results from Navigator.pop and WillPopScope2',
      (WidgetTester tester) async {
        bool? navResult;
        bool? willPopResult;

        final GoRouter router = GoRouter(
          routes: <RouteBase>[
            GoRoute(
              path: '/',
              builder: (BuildContext context, GoRouterState state) => Scaffold(
                body: Column(
                  children: <Widget>[
                    TextButton(
                      onPressed: () async {
                        navResult = await GoRouter.of(
                          context,
                        ).push<bool>('/nav');
                      },
                      child: const Text('open-nav'),
                    ),
                    TextButton(
                      onPressed: () async {
                        willPopResult = await GoRouter.of(
                          context,
                        ).push<bool>('/willpop');
                      },
                      child: const Text('open-willpop'),
                    ),
                  ],
                ),
              ),
            ),
            GoRoute(
              path: '/nav',
              builder: (BuildContext context, GoRouterState state) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('pop-true'),
                ),
              ),
            ),
            GoRoute(
              path: '/willpop',
              builder: (BuildContext context, GoRouterState state) =>
                  WillPopScope2(
                    onWillPop: () async => (true, false),
                    child: Scaffold(
                      body: TextButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        child: const Text('maybe-pop-false'),
                      ),
                    ),
                  ),
            ),
          ],
        );

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('open-nav'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('pop-true'));
        await tester.pumpAndSettle();
        expect(navResult, isTrue);

        await tester.tap(find.text('open-willpop'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('maybe-pop-false'));
        await tester.pumpAndSettle();
        expect(willPopResult, isFalse);
      },
    );
  });
}
