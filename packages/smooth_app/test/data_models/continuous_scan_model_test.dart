import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';

import '../tests_utils/local_database_mock.dart';

class _TestLocalDatabase extends MockLocalDatabase {
  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);

  int notifyCount = 0;

  @override
  void notifyListeners() {
    notifyCount++;
  }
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

  late Directory directory;
  late _TestLocalDatabase localDatabase;
  late _FakeDaoProduct daoProduct;
  late DaoProductList daoProductList;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('continuous_scan_test_');
    Hive.init(directory.path);
    localDatabase = _TestLocalDatabase();
    daoProduct = _FakeDaoProduct(localDatabase);
    daoProductList = DaoProductList(localDatabase);
    daoProductList.registerAdapter();
    await daoProductList.init();
  });

  tearDown(() async {
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  test(
    'replaces scanned GS1 string with server canonical barcode and stops loading',
    () async {
      int queryCount = 0;
      final ContinuousScanModel model = ContinuousScanModel(
        daoProduct: daoProduct,
        daoProductList: daoProductList,
        queryBarcode: (String barcode) async {
          queryCount++;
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

      final bool added = await model.onScan(gs1DataMatrix);
      expect(added, isTrue);

      await pumpEventQueue();

      expect(queryCount, 1);
      expect(model.getBarcodes(), <String>[canonicalBarcode]);
      expect(model.getBarcodeState(gs1DataMatrix), isNull);
      expect(
        model.getBarcodeState(canonicalBarcode),
        ScannedProductState.FOUND,
      );
      expect(model.latestConsultedBarcode, canonicalBarcode);
      expect(await daoProduct.get(gs1DataMatrix), isNull);
      expect(await daoProduct.get(canonicalBarcode), isNotNull);

      final ProductList session = ProductList.scanSession();
      await daoProductList.get(session);
      expect(session.barcodes, <String>[canonicalBarcode]);

      // Re-scanning the same GS1 code maps via the alias instead of re-fetching.
      final bool addedAgain = await model.onScan(gs1DataMatrix);
      expect(addedAgain, isFalse);
      expect(queryCount, 1);
      expect(model.latestConsultedBarcode, canonicalBarcode);
    },
  );

  test(
    'deduplicates when canonical barcode was already scanned before GS1 scan',
    () async {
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
        queryBarcode: (String barcode) async => FetchedProduct.found(existing),
      );
      await model.load(localDatabase);

      await model.onScan(gs1DataMatrix);
      await pumpEventQueue();

      expect(model.getBarcodes(), <String>['12345678', canonicalBarcode]);
      expect(model.getBarcodeState(gs1DataMatrix), isNull);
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
      final ContinuousScanModel model = ContinuousScanModel(
        daoProduct: daoProduct,
        daoProductList: daoProductList,
        queryBarcode: (String barcode) async =>
            FetchedProduct.found(_incompleteProduct(canonicalBarcode)),
      );
      await model.load(localDatabase);

      await model.onScan(gs1DataMatrix);
      await pumpEventQueue();

      expect(model.getBarcodes(), <String>[canonicalBarcode]);
      expect(model.getBarcodeState(gs1DataMatrix), isNull);
      expect(
        model.getBarcodeState(canonicalBarcode),
        ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
      );
      expect(model.latestConsultedBarcode, canonicalBarcode);

      for (final ProductList list in <ProductList>[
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
      final Product existing = _validProduct(canonicalBarcode);
      await daoProduct.put(
        existing,
        OpenFoodFactsLanguage.ENGLISH,
        productType: ProductType.food,
      );

      final ContinuousScanModel model = ContinuousScanModel(
        daoProduct: daoProduct,
        daoProductList: daoProductList,
        queryBarcode: (String barcode) async => FetchedProduct.found(existing),
      );
      await model.load(localDatabase);

      // Scan canonical first so _latestFoundBarcode == canonicalBarcode.
      await model.onScan(canonicalBarcode);
      await pumpEventQueue();

      // Simulate stored session/history containing raw GS1 without _productList
      // containing it in memory (e.g. cached fallback push + onCreateProduct).
      await daoProductList.push(ProductList.scanSession(), gs1DataMatrix);
      await daoProductList.push(ProductList.scanHistory(), gs1DataMatrix);
      await daoProductList.push(ProductList.history(), gs1DataMatrix);

      final int notifyBefore = localDatabase.notifyCount;

      await model.onCreateProduct(gs1DataMatrix);
      await pumpEventQueue();

      expect(localDatabase.notifyCount, greaterThan(notifyBefore));

      for (final ProductList list in <ProductList>[
        ProductList.scanSession(),
        ProductList.scanHistory(),
        ProductList.history(),
      ]) {
        await daoProductList.get(list);
        expect(list.barcodes, isNot(contains(gs1DataMatrix)));
        expect(list.barcodes, contains(canonicalBarcode));
      }
    },
  );

  test(
    'serializes concurrent push and set mutations in DaoProductList',
    () async {
      final ProductList session = ProductList.scanSession();
      await daoProductList.push(session, gs1DataMatrix);

      await Future.wait<void>(<Future<void>>[
        daoProductList.set(session, gs1DataMatrix, false),
        daoProductList.push(session, '11111111'),
        daoProductList.push(session, canonicalBarcode),
      ]);

      await daoProductList.get(session);
      expect(session.barcodes, <String>['11111111', canonicalBarcode]);
    },
  );
}
