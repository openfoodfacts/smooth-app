import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/dao_transient_operation.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../tests_utils/local_database_mock.dart';

class _LocalDatabase extends MockLocalDatabase {
  _LocalDatabase(this.database);

  @override
  final Database database;

  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);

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

  late Directory directory;
  late Database database;
  late _LocalDatabase localDatabase;
  late ContinuousScanModel model;

  setUpAll(sqfliteFfiInit);

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('scan_model_test_');
    Hive.init(directory.path);
    database = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await DaoProduct.onUpgrade(database, 0, 1);
    localDatabase = _LocalDatabase(database);
    final DaoProductList daoProductList = DaoProductList(localDatabase);
    daoProductList.registerAdapter();
    await daoProductList.init();
    model = (await ContinuousScanModel().load(localDatabase))!;
  });

  tearDown(() async {
    await database.close();
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  Future<List<String>> getList(ProductList productList) async {
    await DaoProductList(localDatabase).get(productList);
    return productList.barcodes;
  }

  group('ContinuousScanModel.onProductAdded', () {
    test('keeps a newly added product in the carousel (#5962)', () async {
      await DaoProduct(localDatabase).put(
        Product(barcode: barcode),
        OpenFoodFactsLanguage.ENGLISH,
        productType: ProductType.food,
      );

      await model.onProductAdded(barcode);

      expect(model.getBarcodes(), <String>[barcode]);
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);
      expect(model.latestConsultedBarcode, barcode);
      expect(await getList(ProductList.scanSession()), <String>[barcode]);
      expect(await getList(ProductList.scanHistory()), <String>[barcode]);

      // The carousel used to be rebuilt from the scan session at this point,
      // which dropped the new product.
      await model.refresh();
      expect(model.getBarcodes(), <String>[barcode]);
    });

    test('keeps a new product that is not uploaded yet (offline)', () async {
      // The product only reaches the local database once uploaded.
      localDatabase.upToDate.pendingChanges.add(barcode);

      await model.onProductAdded(barcode);

      expect(model.getBarcodes(), <String>[barcode]);
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);
      expect(model.latestConsultedBarcode, barcode);
      expect(await getList(ProductList.scanSession()), <String>[barcode]);
    });

    test('ignores a product that was not created', () async {
      await model.onProductAdded(barcode);

      expect(model.getBarcodes(), isEmpty);
      expect(model.getBarcodeState(barcode), isNull);
      expect(await getList(ProductList.scanSession()), isEmpty);
    });
  });

  group('UpToDateProductProvider.getLastChangeId', () {
    test(
      'tracks only local user changes and survives loseInterest and terminate',
      () async {
        final DaoTransientOperation daoTransientOperation =
            DaoTransientOperation(localDatabase);
        daoTransientOperation.registerAdapter();
        await daoTransientOperation.init();
        final UpToDateProductProvider provider = UpToDateProductProvider(
          localDatabase,
        );

        expect(provider.getLastChangeId(barcode), 0);

        provider.showInterest(barcode);
        provider.setLatestDownloadedProduct(
          Product(barcode: barcode),
          notify: false,
        );
        expect(provider.getLastChangeId(barcode), 0);

        final Future<void> addFuture = provider.addChange(
          'DETAILS;1',
          Product(barcode: barcode, productName: 'Test'),
        );
        final int afterSyncUpdate = provider.getLastChangeId(barcode);
        expect(afterSyncUpdate, greaterThan(0));
        await addFuture;

        provider.loseInterest(barcode);
        expect(provider.getLastChangeId(barcode), afterSyncUpdate);

        provider.terminate('DETAILS;1');
        expect(provider.getLastChangeId(barcode), afterSyncUpdate);
      },
    );
  });

  group('ContinuousScanModel.onScan', () {
    test('returns false for https://openfoodfacts.app/', () async {
      final ContinuousScanModel scanModel = ContinuousScanModel();
      expect(await scanModel.onScan('https://openfoodfacts.app/'), isFalse);
    });

    test(
      'returns false for a URL without GS1 Application Identifiers',
      () async {
        final ContinuousScanModel scanModel = ContinuousScanModel();
        expect(
          await scanModel.onScan('https://example.com/some/page'),
          isFalse,
        );
      },
    );

    test('returns false for a URL with a numeric path segment', () async {
      final ContinuousScanModel scanModel = ContinuousScanModel();
      expect(
        await scanModel.onScan('https://example.com/news/2026/launch'),
        isFalse,
      );
    });

    test('returns false for numeric code shorter than 4 digits', () async {
      final ContinuousScanModel scanModel = ContinuousScanModel();
      expect(await scanModel.onScan('123'), isFalse);
    });
  });
}
