import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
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
import 'package:visibility_detector/visibility_detector.dart';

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
  const String otherBarcode = '3017620422003';

  setUpAll(() {
    sqfliteFfiInit();
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  Future<(ThemeProvider, ThemeData)> initTheme() async {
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
    return (themeProvider, themeData);
  }

  Widget wrapCard({
    required ThemeProvider themeProvider,
    required ThemeData themeData,
    required LocalDatabase localDatabase,
    required Widget child,
  }) => Provider<FileLoader>.value(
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
              child: child,
            ),
          ),
        ),
      ),
    ),
  );

  group('ScanProductCardLoader', () {
    testWidgets(
      'asks once to fetch a product that is neither stored nor pending',
      (WidgetTester tester) async {
        final (ThemeProvider themeProvider, ThemeData themeData) =
            await initTheme();

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        int calls = 0;
        Widget card() => wrapCard(
          themeProvider: themeProvider,
          themeData: themeData,
          localDatabase: localDatabase,
          child: ScanProductCardLoader(
            barcode: barcode,
            onRemoveProduct: (_) {},
            onProductUnavailable: () => calls++,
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

    testWidgets(
      'notifies again when switching to a different missing barcode',
      (WidgetTester tester) async {
        final (ThemeProvider themeProvider, ThemeData themeData) =
            await initTheme();

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        final List<String> notifiedBarcodes = <String>[];
        Widget card(String currentBarcode) => wrapCard(
          themeProvider: themeProvider,
          themeData: themeData,
          localDatabase: localDatabase,
          child: ScanProductCardLoader(
            barcode: currentBarcode,
            onRemoveProduct: (_) {},
            onProductUnavailable: () => notifiedBarcodes.add(currentBarcode),
          ),
        );

        await tester.runAsync(() async {
          await tester.pumpWidget(card(barcode));
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(notifiedBarcodes, <String>[barcode]);

        // Switching to a second missing barcode on the same unkeyed widget
        // must not be suppressed by the first notification.
        await tester.runAsync(() async {
          await tester.pumpWidget(card(otherBarcode));
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(notifiedBarcodes, <String>[barcode, otherBarcode]);

        // Rebuilding with the second barcode does not notify a second time.
        await tester.runAsync(() async {
          await tester.pumpWidget(card(otherBarcode));
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(notifiedBarcodes, <String>[barcode, otherBarcode]);

        await tester.runAsync(database.close);
      },
    );

    testWidgets(
      'does not fire a delayed callback after barcode switch or dispose',
      (WidgetTester tester) async {
        final (ThemeProvider themeProvider, ThemeData themeData) =
            await initTheme();

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        final List<String> notifiedBarcodes = <String>[];
        Widget card(String currentBarcode) => wrapCard(
          themeProvider: themeProvider,
          themeData: themeData,
          localDatabase: localDatabase,
          child: ScanProductCardLoader(
            barcode: currentBarcode,
            onRemoveProduct: (_) {},
            onProductUnavailable: () => notifiedBarcodes.add(currentBarcode),
          ),
        );

        // Schedule barcode's post-frame callback, then switch immediately
        // before pumping the next frame.
        await tester.runAsync(() async {
          await tester.pumpWidget(card(barcode));
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pumpWidget(card(otherBarcode));
        await tester.pump();
        expect(notifiedBarcodes, isNot(contains(barcode)));

        // Dispose after a query completes and before the post-frame callback.
        notifiedBarcodes.clear();
        await tester.runAsync(() async {
          await tester.pumpWidget(card(barcode));
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        expect(notifiedBarcodes, isEmpty);

        await tester.runAsync(database.close);
      },
    );

    testWidgets(
      'does not request a fetch when onProductUnavailable is null (#7844)',
      (WidgetTester tester) async {
        final (ThemeProvider themeProvider, ThemeData themeData) =
            await initTheme();

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        await tester.runAsync(() async {
          await tester.pumpWidget(
            wrapCard(
              themeProvider: themeProvider,
              themeData: themeData,
              localDatabase: localDatabase,
              child: ScanProductCardLoader(
                barcode: barcode,
                onRemoveProduct: (_) {},
              ),
            ),
          );
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(tester.takeException(), isNull);

        await tester.runAsync(database.close);
      },
    );

    testWidgets(
      'CACHED product absent locally retries once then stops once state becomes FOUND (#7844)',
      (WidgetTester tester) async {
        final (ThemeProvider themeProvider, ThemeData themeData) =
            await initTheme();

        late Database database;
        await tester.runAsync(() async {
          database = await databaseFactoryFfi.openDatabase(
            inMemoryDatabasePath,
          );
          await DaoProduct.onUpgrade(database, 0, 1);
        });
        final _LocalDatabase localDatabase = _LocalDatabase(database);

        int retries = 0;
        ScannedProductState state = ScannedProductState.CACHED;
        late StateSetter setHostState;

        Widget buildHost() => StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            setHostState = setState;
            return wrapCard(
              themeProvider: themeProvider,
              themeData: themeData,
              localDatabase: localDatabase,
              child: ScanProductCardLoader(
                barcode: barcode,
                onRemoveProduct: (_) {},
                onProductUnavailable: state == ScannedProductState.CACHED
                    ? () {
                        retries++;
                        setHostState(() => state = ScannedProductState.LOADING);
                      }
                    : null,
              ),
            );
          },
        );

        await tester.runAsync(() async {
          await tester.pumpWidget(buildHost());
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(retries, 1);
        expect(state, ScannedProductState.LOADING);

        // Server returned a product under a canonical barcode different from
        // the scanned one, so the scanned barcode moves to FOUND while still
        // absent from DaoProduct.
        setHostState(() => state = ScannedProductState.FOUND);
        await tester.runAsync(() async {
          await tester.pump();
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(retries, 1);

        // Further rebuilds must not trigger any additional retry.
        await tester.runAsync(() async {
          await tester.pump();
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump();
        expect(retries, 1);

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
