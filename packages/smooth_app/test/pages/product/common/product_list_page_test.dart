import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/pages/all_product_list_modal.dart';
import 'package:smooth_app/pages/product/common/product_list_item_simple.dart';
import 'package:smooth_app/pages/product/common/product_list_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/autosize_text.dart';
import 'package:smooth_app/widgets/smooth_menu_button.dart';
import 'package:smooth_app/widgets/smooth_view_padding.dart';
import 'package:sqflite/sqflite.dart';

import '../../../tests_utils/local_database_mock.dart';
import '../../../tests_utils/mocks.dart';

/// SQL database without any product.
class _EmptyDatabase extends Fake implements Database {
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
  }) async => <Map<String, Object?>>[];

  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) async => 0;
}

/// Pretends that all the products are known, so that nothing is downloaded.
class _UpToDateProductProvider extends UpToDateProductProvider {
  _UpToDateProductProvider(super.localDatabase);

  @override
  bool hasPendingChanges(String barcode) => true;

  @override
  Product getLocalUpToDate(Product initialProduct) => initialProduct;
}

/// Local database that really notifies its listeners.
class _LocalDatabase extends MockLocalDatabase {
  final ValueNotifier<int> _changes = ValueNotifier<int>(0);

  @override
  void addListener(VoidCallback listener) => _changes.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      _changes.removeListener(listener);

  @override
  void notifyListeners() => _changes.value++;

  @override
  final Database database = _EmptyDatabase();

  @override
  late final UpToDateProductProvider upToDate = _UpToDateProductProvider(this);

  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);
}

void main() {
  late Directory directory;
  late _LocalDatabase localDatabase;
  late DaoProductList dao;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('product_list_page_');
    Hive.init(directory.path);
    localDatabase = _LocalDatabase();
    dao = DaoProductList(localDatabase);
    dao.registerAdapter();
    await dao.init();
  });

  tearDown(() async {
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  /// Runs a database [action] in the zone of the test, like the page does.
  ///
  /// The database works in real time: the fake time of the animations stops.
  Future<void> run(
    WidgetTester tester,
    Future<void> Function() action,
  ) async {
    bool done = false;
    final Future<void> future = action().whenComplete(() => done = true);
    do {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 1)),
      );
      await tester.pump();
    } while (!done);
    await future;
  }

  /// Waits for the animations and the database operations of the page.
  ///
  /// The database runs its operations one after the other: when the ones below
  /// are done, the ones of the page are done too, even on a slow computer.
  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 20; i++) {
      await run(tester, () async {
        await dao.put(ProductList.scanHistory());
        await dao.get(ProductList.scanHistory());
      });
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// Test that closes the database itself: [tearDown] runs in another zone, and
  /// would wait forever for the database operations of the page.
  void testPage(String description, WidgetTesterCallback callback) =>
      testWidgets(description, (WidgetTester tester) async {
        try {
          await callback(tester);
        } finally {
          await settle(tester);
          await run(tester, Hive.close);
        }
      });
  Future<void> store(
    WidgetTester tester,
    ProductList productList,
    List<String> barcodes,
  ) async {
    productList.set(barcodes);
    await run(tester, () => dao.put(productList));
  }

  Future<List<String>> stored(
    WidgetTester tester,
    ProductList productList,
  ) async {
    await run(tester, () => dao.get(productList));
    return productList.barcodes;
  }

  List<String> displayed(WidgetTester tester) => tester
      .widgetList<ProductListItemSimple>(find.byType(ProductListItemSimple))
      .map((ProductListItemSimple item) => item.barcode)
      .toList();

  Future<void> pumpPage(
    WidgetTester tester,
    ProductList productList, {
    ContinuousScanModel? scanModel,
  }) async {
    tester.view.physicalSize = const Size(411, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    final ProductPreferences productPreferences = ProductPreferences(
      ProductPreferencesSelection(
        setImportance: userPreferences.setImportance,
        getImportance: userPreferences.getImportance,
        notify: () {},
      ),
    );
    await tester.runAsync(() => productPreferences.init(PlatformAssetBundle()));
    await userPreferences.init(productPreferences);
    await ProductQuery.setCountry(userPreferences, 'fr');
    ProductQuery.setLanguage(null, userPreferences, languageCode: 'en');
    ProductQuery.setQueryType(userPreferences);

    await run(tester, () => dao.get(productList));
    await tester.pumpWidget(
      SmoothViewPadding(
        child: MockSmoothApp(
          userPreferences,
          UserManagementProvider(),
          productPreferences,
          ThemeProvider(userPreferences),
          TextContrastProvider(userPreferences),
          ColorProvider(userPreferences),
          ChangeNotifierProvider<ContinuousScanModel>.value(
            value: scanModel ?? ContinuousScanModel(),
            child: ProductListPage(productList),
          ),
          localDatabase: localDatabase,
        ),
      ),
    );
    await settle(tester);
  }

  Future<void> swipeAway(WidgetTester tester, String barcode) async {
    await tester.drag(find.byKey(Key(barcode)), const Offset(-1000, 0));
    await settle(tester);
    expect(displayed(tester), isNot(contains(barcode)));
  }

  /// Opens another list with the title of the page.
  Future<void> openList(
    WidgetTester tester, {
    required String from,
    required String to,
  }) async {
    await tester.tap(
      find.byWidgetPredicate(
        (Widget widget) => widget is AutoSizeText && widget.text == from,
      ),
    );
    await settle(tester);
    await tester.tap(find.text(to).last);
    await settle(tester);
  }

  Future<void> undo(WidgetTester tester) async {
    await tester.tap(find.text('Undo'));
    await settle(tester);
  }

  testPage('Undo puts the product back at its place', (
    WidgetTester tester,
  ) async {
    await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
    await pumpPage(tester, ProductList.user('Fruits'));

    await swipeAway(tester, '2');
    await undo(tester);

    expect(displayed(tester), <String>['1', '2', '3']);
    expect(await stored(tester, ProductList.user('Fruits')), <String>[
      '1',
      '2',
      '3',
    ]);
  });

  testPage('Undo does not change another list opened since then', (
    WidgetTester tester,
  ) async {
    await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
    await store(tester, ProductList.user('Drinks'), <String>['4', '5', '6']);
    await pumpPage(tester, ProductList.user('Fruits'));

    await swipeAway(tester, '2');
    await openList(tester, from: 'Fruits', to: 'Drinks');

    expect(displayed(tester), <String>['4', '5', '6']);
    await undo(tester);

    expect(displayed(tester), <String>['4', '5', '6']);
    expect(await stored(tester, ProductList.user('Drinks')), <String>[
      '4',
      '5',
      '6',
    ]);
    expect(await stored(tester, ProductList.user('Fruits')), <String>[
      '1',
      '2',
      '3',
    ]);
  });

  testPage('a product added since then is kept', (WidgetTester tester) async {
    await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
    await pumpPage(tester, ProductList.user('Fruits'));
    // Like "Add to list" on the product page: this page isn't refreshed.
    await run(tester, () => dao.set(ProductList.user('Fruits'), '4', true));
    await settle(tester);
    expect(displayed(tester), <String>['1', '2', '3']);

    await swipeAway(tester, '2');

    expect(displayed(tester), <String>['1', '3', '4']);
    expect(await stored(tester, ProductList.user('Fruits')), <String>[
      '1',
      '3',
      '4',
    ]);
    await undo(tester);

    expect(displayed(tester), <String>['1', '2', '3', '4']);
    expect(await stored(tester, ProductList.user('Fruits')), <String>[
      '1',
      '2',
      '3',
      '4',
    ]);
  });

  testPage('Undo keeps the order of the history and its new products', (
    WidgetTester tester,
  ) async {
    // The latest product is the last one in the database, and the first one on
    // the page.
    await store(tester, ProductList.history(), <String>['1', '2', '3', '4']);
    await pumpPage(tester, ProductList.history());
    expect(displayed(tester), <String>['4', '3', '2', '1']);

    await swipeAway(tester, '2');
    await run(tester, () => dao.push(ProductList.history(), '5'));
    await undo(tester);

    expect(displayed(tester), <String>['5', '4', '3', '2', '1']);
    expect(await stored(tester, ProductList.history()), <String>[
      '1',
      '2',
      '3',
      '4',
      '5',
    ]);
  });

  testPage('Undo displays the product again on the Scan screen', (
    WidgetTester tester,
  ) async {
    await store(tester, ProductList.scanSession(), <String>['1', '2', '3']);
    final ContinuousScanModel scanModel = ContinuousScanModel();
    await run(tester, () => scanModel.load(localDatabase));
    // Like a product that was not found: on the Scan screen, not in the list.
    await run(
      tester,
      () => dao.set(ProductList.scanSession(), '3', false),
    );
    await pumpPage(tester, ProductList.scanSession(), scanModel: scanModel);

    await swipeAway(tester, '2');
    expect(scanModel.getBarcodes(), <String>['1', '3']);
    await undo(tester);

    expect(scanModel.getBarcodes(), <String>['1', '2', '3']);
    expect(scanModel.getBarcodeState('2'), ScannedProductState.CACHED);
    expect(await stored(tester, ProductList.scanSession()), <String>['1', '2']);
  });

  testPage('the page can be closed while a product is being removed', (
    WidgetTester tester,
  ) async {
    await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
    await pumpPage(tester, ProductList.user('Fruits'));

    // The database only works in real time: it is still busy after that.
    await tester.drag(find.byKey(const Key('2')), const Offset(-1000, 0));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    await settle(tester);

    expect(await stored(tester, ProductList.user('Fruits')), <String>[
      '1',
      '3',
    ]);
  });

  testPage('Undo selects the product again, even if its list was reopened', (
    WidgetTester tester,
  ) async {
    await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
    await pumpPage(tester, ProductList.user('Fruits'));

    await tester.tap(find.text('Multi-select'));
    await settle(tester);
    await tester.tap(find.byKey(const Key('2')));
    await settle(tester);
    await swipeAway(tester, '2');
    await tester.tap(find.byType(SmoothBackButton));
    await settle(tester);
    await openList(tester, from: 'Fruits', to: 'Fruits');
    await undo(tester);
    await tester.tap(find.text('Multi-select'));
    await settle(tester);

    expect(displayed(tester), <String>['1', '2', '3']);
    expect(
      find.descendant(
        of: find.byKey(const Key('2')),
        matching: find.byIcon(Icons.check_box),
      ),
      findsOneWidget,
    );
  });

  /// Chooses an [action] in the menu of the page.
  Future<void> chooseInMenu(WidgetTester tester, String action) async {
    await tester.tap(
      find.byWidgetPredicate(
        (Widget widget) => widget is SmoothPopupMenuButton,
      ),
    );
    await settle(tester);
    await tester.tap(find.text(action).last);
    await settle(tester);
  }

  /// Opens the sheet with all the lists, and chooses an [action] for a [list].
  Future<void> chooseInSheet(
    WidgetTester tester, {
    required String current,
    required String list,
    required String action,
  }) async {
    await tester.tap(
      find.byWidgetPredicate(
        (Widget widget) => widget is AutoSizeText && widget.text == current,
      ),
    );
    await settle(tester);
    await tester.tap(
      find.descendant(
        of: find.ancestor(
          of: find.descendant(
            of: find.byType(AllProductsListModal),
            matching: find.text(list),
          ),
          matching: find.byType(Row),
        ),
        matching: find.byIcon(Icons.more_vert),
      ),
    );
    await settle(tester);
    await tester.tap(find.text(action));
    await settle(tester);
  }

  Future<void> enterName(WidgetTester tester, String name) async {
    await tester.enterText(find.byType(TextFormField), name);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await settle(tester);
  }

  group('Once a product is removed from "Fruits", then', () {
    Future<void> removeFromFruits(WidgetTester tester) async {
      await store(tester, ProductList.user('Fruits'), <String>['1', '2', '3']);
      await store(tester, ProductList.user('Drinks'), <String>['4', '5', '6']);
      await pumpPage(tester, ProductList.user('Fruits'));
      await swipeAway(tester, '2');
      expect(find.text('Undo'), findsOneWidget);
    }

    testPage('"Fruits" is renamed: no "Undo" anymore', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      await chooseInMenu(tester, 'Rename');
      await enterName(tester, 'Vegetables');

      expect(displayed(tester), <String>['1', '3']);
      expect(find.text('Undo'), findsNothing);
    });

    testPage('"Fruits" is renamed in the sheet: no "Undo" anymore', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      await chooseInSheet(
        tester,
        current: 'Fruits',
        list: 'Fruits',
        action: 'Rename',
      );
      await enterName(tester, 'Vegetables');

      expect(dao.exist(ProductList.user('Vegetables')), isTrue);
      expect(find.text('Undo'), findsNothing);
    });

    testPage('"Fruits" is deleted: no "Undo" anymore', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      await chooseInSheet(
        tester,
        current: 'Fruits',
        list: 'Fruits',
        action: 'Delete',
      );
      await tester.tap(find.text('Delete the list'));
      await settle(tester);

      expect(dao.exist(ProductList.user('Fruits')), isFalse);
      expect(find.text('Undo'), findsNothing);
    });

    testPage('"Fruits" is deleted later: other messages stay', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      final ScaffoldMessengerState messenger = ScaffoldMessenger.of(
        tester.element(find.byType(ProductListPage)),
      );
      messenger.removeCurrentSnackBar();
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Other message'),
          duration: Duration(minutes: 1),
        ),
      );
      await settle(tester);
      await chooseInSheet(
        tester,
        current: 'Fruits',
        list: 'Fruits',
        action: 'Delete',
      );
      await tester.tap(find.text('Delete the list'));
      await settle(tester);

      expect(dao.exist(ProductList.user('Fruits')), isFalse);
      expect(find.text('Other message'), findsOneWidget);
    });

    testPage('"Fruits" is deleted: no "Undo" that was waiting either', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      ScaffoldMessenger.of(
        tester.element(find.byType(ProductListPage)),
      ).showSnackBar(const SnackBar(content: Text('Other message')));
      await swipeAway(tester, '1');
      expect(find.text('Undo'), findsOneWidget);

      await chooseInSheet(
        tester,
        current: 'Fruits',
        list: 'Fruits',
        action: 'Delete',
      );
      await tester.tap(find.text('Delete the list'));
      await settle(tester);
      await tester.pump(const Duration(minutes: 1));
      await settle(tester);

      expect(dao.exist(ProductList.user('Fruits')), isFalse);
      expect(find.text('Undo'), findsNothing);
    });

    testPage('another list is renamed: "Undo" still works', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      await openList(tester, from: 'Fruits', to: 'Drinks');
      await chooseInMenu(tester, 'Rename');
      await enterName(tester, 'Juices');
      await undo(tester);

      expect(displayed(tester), <String>['4', '5', '6']);
      expect(await stored(tester, ProductList.user('Fruits')), <String>[
        '1',
        '2',
        '3',
      ]);
    });

    testPage('"Fruits" is emptied: "Undo" adds only this product', (
      WidgetTester tester,
    ) async {
      await removeFromFruits(tester);
      await chooseInMenu(tester, 'Empty the list');
      await tester.tap(find.text('Empty the list').last);
      await settle(tester);
      expect(displayed(tester), isEmpty);
      await undo(tester);

      expect(displayed(tester), <String>['2']);
    });
  });
}
