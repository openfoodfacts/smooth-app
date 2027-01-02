import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/dao_transient_operation.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../tests_utils/local_database_mock.dart';

class _TestLocalDatabase extends MockLocalDatabase {
  _TestLocalDatabase(this.database);

  @override
  final Database database;

  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);

  @override
  final _UpToDateProductProvider upToDate = _UpToDateProductProvider();

  int notifyCount = 0;

  @override
  void notifyListeners() {
    notifyCount++;
  }
}

/// Only knows which barcodes have local changes that are not uploaded yet.
class _UpToDateProductProvider extends Mock implements UpToDateProductProvider {
  final Set<String> pendingChanges = <String>{};

  @override
  bool hasPendingChanges(String barcode) => pendingChanges.contains(barcode);
}

class _FakeDaoProduct extends DaoProduct {
  _FakeDaoProduct(super.localDatabase);

  final Map<String, Product> _products = <String, Product>{};

  @override
  Future<Product?> get(String barcode) async => _products[barcode];

  @override
  Future<void> put(
    Product product,
    OpenFoodFactsLanguage language, {
    required ProductType productType,
  }) async {
    _products[product.barcode!] = product;
  }
}

Product _validProduct(String barcode) => Product(
  barcode: barcode,
  productName: 'Prince',
  statesTags: const <String>['en:complete'],
);

Product _incompleteProduct(String barcode) => Product(
  barcode: barcode,
  productName: 'Prince',
  statesTags: const <String>['en:photos-to-be-uploaded'],
);

void main() {
  const String gs1DataMatrix = '(01)07622210449283(17)270101';
  const String canonicalBarcode = '7622210449283';
  const String barcode = '2005341163931';

  late Directory directory;
  late Database database;
  late _TestLocalDatabase localDatabase;
  late _FakeDaoProduct daoProduct;
  late DaoProductList daoProductList;

  setUpAll(sqfliteFfiInit);

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('continuous_scan_test_');
    Hive.init(directory.path);
    database = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await DaoProduct.onUpgrade(database, 0, 1);
    localDatabase = _TestLocalDatabase(database);
    daoProduct = _FakeDaoProduct(localDatabase);
    daoProductList = DaoProductList(localDatabase);
    daoProductList.registerAdapter();
    await daoProductList.init();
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

  group('ContinuousScanModel barcode reconciliation', () {
    test(
      'replaces scanned raw barcode with server canonical barcode and reuses alias',
      () async {
        const String rawBarcode = '0007622210449283';
        final List<String> queriedBarcodes = <String>[];
        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async {
            queriedBarcodes.add(barcode);
            final Product product = _validProduct(canonicalBarcode);
            await daoProduct.put(
              product,
              OpenFoodFactsLanguage.ENGLISH,
              productType: ProductType.food,
            );
            return FetchedProduct.found(product);
          },
        );
        await model.load(localDatabase);

        final bool added = await model.onScan(rawBarcode);
        expect(added, isTrue);

        await pumpEventQueue();

        expect(queriedBarcodes, <String>[rawBarcode]);
        expect(model.getBarcodes(), <String>[canonicalBarcode]);
        expect(model.getBarcodeState(rawBarcode), isNull);
        expect(
          model.getBarcodeState(canonicalBarcode),
          ScannedProductState.FOUND,
        );
        expect(model.latestConsultedBarcode, canonicalBarcode);
        expect(await daoProduct.get(rawBarcode), isNull);
        expect(await daoProduct.get(canonicalBarcode), isNotNull);

        final ProductList session = ProductList.scanSession();
        await daoProductList.get(session);
        expect(session.barcodes, <String>[canonicalBarcode]);

        // Re-scanning the same raw code maps via the alias instead of re-fetching.
        final bool addedAgain = await model.onScan(rawBarcode);
        expect(addedAgain, isFalse);
        expect(queriedBarcodes, <String>[rawBarcode]);
        expect(model.latestConsultedBarcode, canonicalBarcode);
      },
    );

    test(
      'deduplicates when canonical barcode was already scanned before raw server-resolved scan',
      () async {
        const String rawBarcode = '0007622210449283';
        final Product existing = _validProduct(canonicalBarcode);
        await daoProduct.put(
          existing,
          OpenFoodFactsLanguage.ENGLISH,
          productType: ProductType.food,
        );
        await daoProductList.push(ProductList.scanSession(), canonicalBarcode);
        await daoProductList.push(ProductList.scanSession(), '12345678');

        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async =>
              FetchedProduct.found(existing),
        );
        await model.load(localDatabase);

        await model.onScan(rawBarcode);
        await pumpEventQueue();

        expect(model.getBarcodes(), <String>['12345678', canonicalBarcode]);
        expect(model.getBarcodeState(rawBarcode), isNull);
        expect(
          model.getBarcodeState(canonicalBarcode),
          ScannedProductState.FOUND,
        );
        expect(model.latestConsultedBarcode, canonicalBarcode);
      },
    );

    test(
      'reconciles canonical barcode even when product is missing photos',
      () async {
        const String rawBarcode = '0007622210449283';
        final List<String> queriedBarcodes = <String>[];
        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async {
            queriedBarcodes.add(barcode);
            return FetchedProduct.found(_incompleteProduct(canonicalBarcode));
          },
        );
        await model.load(localDatabase);

        await model.onScan(rawBarcode);
        await pumpEventQueue();

        expect(queriedBarcodes, <String>[rawBarcode]);
        expect(model.getBarcodes(), <String>[canonicalBarcode]);
        expect(model.getBarcodeState(rawBarcode), isNull);
        expect(
          model.getBarcodeState(canonicalBarcode),
          ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
        );
        expect(model.latestConsultedBarcode, canonicalBarcode);

        for (final ProductList list in <ProductList>[
          ProductList.scanSession(),
          ProductList.scanHistory(),
          ProductList.history(),
        ]) {
          await daoProductList.get(list);
          expect(list.barcodes, isEmpty);
        }
      },
    );

    test(
      'migrates legacy raw GS1 membership in history lists even when canonical product is incomplete',
      () async {
        await daoProductList.push(ProductList.scanSession(), gs1DataMatrix);
        await daoProductList.push(ProductList.scanHistory(), gs1DataMatrix);
        await daoProductList.push(ProductList.history(), gs1DataMatrix);

        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async =>
              FetchedProduct.found(_incompleteProduct(canonicalBarcode)),
        );
        await model.load(localDatabase);

        final int notifyBefore = localDatabase.notifyCount;

        await model.retryBarcodeFetch(gs1DataMatrix);
        await pumpEventQueue();

        expect(
          model.getBarcodeState(canonicalBarcode),
          ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
        );
        expect(localDatabase.notifyCount, greaterThan(notifyBefore));

        for (final ProductList list in <ProductList>[
          ProductList.scanSession(),
          ProductList.scanHistory(),
          ProductList.history(),
        ]) {
          await daoProductList.get(list);
          expect(list.barcodes, isNot(contains(gs1DataMatrix)));
          expect(list.barcodes, <String>[canonicalBarcode]);
        }
      },
    );

    test(
      'cleans up legacy raw GS1 entry from scan session when refreshed',
      () async {
        await daoProductList.push(ProductList.scanSession(), gs1DataMatrix);
        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async {
            final Product product = _validProduct(canonicalBarcode);
            await daoProduct.put(
              product,
              OpenFoodFactsLanguage.ENGLISH,
              productType: ProductType.food,
            );
            return FetchedProduct.found(product);
          },
        );
        await model.load(localDatabase);

        expect(model.getBarcodes(), <String>[gs1DataMatrix]);
        expect(
          model.getBarcodeState(gs1DataMatrix),
          ScannedProductState.CACHED,
        );

        await model.retryBarcodeFetch(gs1DataMatrix);
        await pumpEventQueue();

        expect(model.getBarcodes(), <String>[canonicalBarcode]);
        expect(model.getBarcodeState(gs1DataMatrix), isNull);
        expect(
          model.getBarcodeState(canonicalBarcode),
          ScannedProductState.FOUND,
        );

        final ProductList session = ProductList.scanSession();
        await daoProductList.get(session);
        expect(session.barcodes, <String>[canonicalBarcode]);
      },
    );

    test(
      'removes raw barcode from storage and notifies db even when absent from _productList and canonical is latestFoundBarcode',
      () async {
        const String rawBarcode = '0007622210449283';
        final Product existing = _validProduct(canonicalBarcode);
        await daoProduct.put(
          existing,
          OpenFoodFactsLanguage.ENGLISH,
          productType: ProductType.food,
        );

        final ContinuousScanModel model = ContinuousScanModel(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
          queryBarcode: (String barcode) async =>
              FetchedProduct.found(existing),
        );
        await model.load(localDatabase);

        // Scan canonical first so _latestFoundBarcode == canonicalBarcode.
        await model.onScan(canonicalBarcode);
        await pumpEventQueue();

        // Simulate stored session/history containing raw barcode without _productList
        // containing it in memory (e.g. cached fallback push + onCreateProduct).
        await daoProductList.push(ProductList.scanSession(), rawBarcode);
        await daoProductList.push(ProductList.scanHistory(), rawBarcode);
        await daoProductList.push(ProductList.history(), rawBarcode);

        final int notifyBefore = localDatabase.notifyCount;

        await model.onCreateProduct(rawBarcode);
        await expectLater(
          () async {
            while (localDatabase.notifyCount <= notifyBefore) {
              await Future<void>.delayed(const Duration(milliseconds: 5));
            }
            return localDatabase.notifyCount;
          }(),
          completion(greaterThan(notifyBefore)),
        );
        await pumpEventQueue();

        for (final ProductList list in <ProductList>[
          ProductList.scanSession(),
          ProductList.scanHistory(),
          ProductList.history(),
        ]) {
          await daoProductList.get(list);
          expect(list.barcodes, isNot(contains(rawBarcode)));
          expect(list.barcodes, contains(canonicalBarcode));
        }
      },
    );

    test(
      'serializes concurrent push and set mutations across DaoProductList instances',
      () async {
        final DaoProductList otherDaoProductList = DaoProductList(
          localDatabase,
        );
        final ProductList session = ProductList.scanSession();
        await daoProductList.push(session, gs1DataMatrix);

        await Future.wait<void>(<Future<void>>[
          daoProductList.set(session, gs1DataMatrix, false),
          otherDaoProductList.push(session, '11111111'),
          daoProductList.push(session, canonicalBarcode),
        ]);

        await daoProductList.get(session);
        expect(session.barcodes, <String>['11111111', canonicalBarcode]);
      },
    );
  });

  group('ContinuousScanModel.onProductAdded', () {
    test('keeps a newly added product in the carousel (#5962)', () async {
      final ContinuousScanModel model = (await ContinuousScanModel().load(
        localDatabase,
      ))!;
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
      final ContinuousScanModel model = (await ContinuousScanModel().load(
        localDatabase,
      ))!;
      // The product only reaches the local database once uploaded.
      localDatabase.upToDate.pendingChanges.add(barcode);

      await model.onProductAdded(barcode);

      expect(model.getBarcodes(), <String>[barcode]);
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);
      expect(model.latestConsultedBarcode, barcode);
      expect(await getList(ProductList.scanSession()), <String>[barcode]);
    });

    test('ignores a product that was not created', () async {
      final ContinuousScanModel model = (await ContinuousScanModel().load(
        localDatabase,
      ))!;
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
}
