import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/pages/scan/carousel/scan_carousel.dart';
import 'package:smooth_app/pages/scan/scan_product_card_loader.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

class _NoRiveFile implements FileLoader {
  @override
  Future<File> file() => Completer<File>().future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _LocalDatabase extends MockLocalDatabase {
  _LocalDatabase(this.database);

  @override
  final Database database;

  @override
  final _UpToDateProductProvider upToDate = _UpToDateProductProvider();
}

/// Only knows which barcodes have local changes that are not uploaded yet.
class _UpToDateProductProvider extends Mock implements UpToDateProductProvider {
  final Set<String> pendingChanges = <String>{};

  @override
  bool hasPendingChanges(String barcode) => pendingChanges.contains(barcode);
}

void main() {
  const String barcode = '2005341163931';

  setUpAll(sqfliteFfiInit);

  group('ScanProductCardLoader', () {
    testWidgets(
      'asks once to fetch a product that is neither stored nor pending',
      (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(mockSharedPreferences());
        final UserPreferences userPreferences =
            await UserPreferences.getUserPreferences();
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

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        int calls = 0;
        Widget card() => Provider<FileLoader>.value(
          value: _NoRiveFile(),
          child: ChangeNotifierProvider<ThemeProvider>.value(
            value: themeProvider,
            child: ChangeNotifierProvider<LocalDatabase>.value(
              value: localDatabase,
              child: MaterialApp(
                localizationsDelegates: appLocalizationsDelegates,
                theme: themeData,
                home: Scaffold(
                  body: Provider<ScanCardDensity>.value(
                    value: ScanCardDensity.NORMAL,
                    child: ScanProductCardLoader(
                      barcode: barcode,
                      onRemoveProduct: (_) {},
                      onProductUnavailable: () => calls++,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

        // The local database query is real asynchronous I/O.
        await tester.runAsync(() async {
          await tester.pumpWidget(card());
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(calls, 1);

        // Rebuilds do not ask again.
        await tester.runAsync(() async {
          await tester.pumpWidget(card());
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(calls, 1);

        await tester.runAsync(database.close);
      },
    );

    testWidgets('does not fetch a product with local pending changes', (
      WidgetTester tester,
    ) async {
      late Database database;
      await tester.runAsync(() async {
        database = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
        await DaoProduct.onUpgrade(database, 0, 1);
      });
      final _LocalDatabase localDatabase = _LocalDatabase(database);
      localDatabase.upToDate.pendingChanges.add(barcode);

      int calls = 0;
      await tester.runAsync(() async {
        await tester.pumpWidget(
          ChangeNotifierProvider<LocalDatabase>.value(
            value: localDatabase,
            child: MaterialApp(
              home: ScanProductCardLoader(
                barcode: barcode,
                onRemoveProduct: (_) {},
                onProductUnavailable: () => calls++,
              ),
            ),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      // The found card needs more providers than this test sets up: we only
      // check that no fetch was requested.
      tester.takeException();
      await tester.pump();
      tester.takeException();
      expect(calls, 0);

      await tester.runAsync(database.close);
    });
  });
}
