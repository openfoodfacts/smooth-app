import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/pages/all_product_list_modal.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_view_padding.dart';

import '../tests_utils/local_database_mock.dart';
import '../tests_utils/mocks.dart';

class _LocalDatabase extends MockLocalDatabase {
  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);
}

// cf. https://github.com/openfoodfacts/smooth-app/issues/8213
void main() {
  late Directory directory;
  late _LocalDatabase localDatabase;
  late UserPreferences userPreferences;
  late ProductPreferences productPreferences;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('product_lists_test_');
    Hive.init(directory.path);
    localDatabase = _LocalDatabase();
    final DaoProductList dao = DaoProductList(localDatabase);
    dao.registerAdapter();
    await dao.init();
    await dao.put(ProductList.user('Groceries'));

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
    ProductQuery.setLanguage(null, userPreferences, languageCode: 'en');
  });

  tearDown(() async {
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  /// Lets the database (real file accesses) and the animations finish.
  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// To be called in the test: its database accesses belong to its fake async
  /// zone, so waiting for them in [tearDown] would never end.
  Future<void> closeDatabase(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    bool closed = false;
    unawaited(Hive.close().then((_) => closed = true));
    for (int i = 0; i < 100 && !closed; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    expect(closed, isTrue);
  }

  Widget app() => SmoothViewPadding(
    child: MockSmoothApp(
      userPreferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(userPreferences),
      TextContrastProvider(userPreferences),
      ColorProvider(userPreferences),
      Scaffold(
        body: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => showSmoothDraggableModalSheet<ProductList>(
              context: context,
              header: const SmoothModalSheetHeader(title: 'Select a list'),
              bodyBuilder: (_) =>
                  AllProductsListModal(currentList: ProductList.history()),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
      localDatabase: localDatabase,
    ),
  );

  Future<void> openMenu(WidgetTester tester) async {
    await tester.pumpWidget(app());
    await tester.tap(find.text('Open'));
    await settle(tester);
    expect(find.text('Groceries'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_vert).first);
    await settle(tester);

    // In the app, opening the menu rebuilds the sheet, which loads the lists
    // again.
    await tester.pumpWidget(app());
    await settle(tester);
  }

  for (final (String action, String title) in <(String, String)>[
    ('Rename', 'Rename list'),
    ('Delete', 'Delete the list?'),
  ]) {
    testWidgets('"$action" works in the menu of a list', (
      WidgetTester tester,
    ) async {
      try {
        await openMenu(tester);

        await tester.tap(find.text(action));
        await settle(tester);

        expect(tester.takeException(), isNull);
        expect(find.text(action), findsNothing);
        expect(find.text(title), findsOneWidget);
      } finally {
        await closeDatabase(tester);
      }
    });
  }
}
