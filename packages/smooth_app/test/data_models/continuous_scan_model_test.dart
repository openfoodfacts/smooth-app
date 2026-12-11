import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/local_database.dart';

import '../tests_utils/local_database_mock.dart';

class _SilentMockLocalDatabase extends MockLocalDatabase {
  @override
  void notifyListeners() {}
}

class _FakeDaoProduct extends DaoProduct {
  _FakeDaoProduct(super.localDatabase, this.products);

  final Map<String, Product> products;

  @override
  Future<Product?> get(String barcode) async => products[barcode];
}

class _FakeDaoProductList extends DaoProductList {
  _FakeDaoProductList(super.localDatabase);

  final List<String> pushedBarcodes = <String>[];

  @override
  Future<bool> push(ProductList productList, String barcode) async {
    pushedBarcodes.add(barcode);
    return true;
  }
}

void main() {
  test(
    '_cachedBarcode emits ScannedProductState.CACHED immediately without 5s wait and preserves CACHED on offline refresh error',
    () async {
      const String barcode = '3017620422003';
      final LocalDatabase localDatabase = _SilentMockLocalDatabase();
      final _FakeDaoProduct daoProduct = _FakeDaoProduct(
        localDatabase,
        <String, Product>{
          barcode: Product(
            barcode: barcode,
            productName: 'Cached Nutella',
            statesTags: <String>['en:complete'],
          ),
        },
      );
      final _FakeDaoProductList daoProductList = _FakeDaoProductList(
        localDatabase,
      );

      final Completer<FetchedProduct> networkCompleter =
          Completer<FetchedProduct>();
      bool queryStarted = false;

      final ContinuousScanModel model = ContinuousScanModel()
        ..initForTesting(
          daoProduct: daoProduct,
          daoProductList: daoProductList,
        )
        ..queryBarcodeOverride = (String code) {
          queryStarted = true;
          return networkCompleter.future;
        };

      final Stopwatch stopwatch = Stopwatch()..start();
      final bool added = await model.onScan(barcode);
      // Allow microtasks for _cacheOrLoadBarcode -> _cachedBarcode -> _addProduct
      await Future<void>.delayed(const Duration(milliseconds: 50));
      stopwatch.stop();

      expect(added, isTrue);
      // Must NOT wait for a 5-second timeout while networkCompleter is still pending.
      expect(stopwatch.elapsed, lessThan(const Duration(seconds: 1)));
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);
      expect(queryStarted, isTrue);

      // Now complete background refresh with an offline error.
      networkCompleter.complete(
        const FetchedProduct.error(
          exceptionString: 'SocketException: Failed host lookup',
          isConnected: false,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));

      // Cached product must stay visible (CACHED), not overwritten with ERROR_INTERNET.
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);
    },
  );

  test(
    '_cachedBarcode upgrades to FOUND when background refresh succeeds',
    () async {
      const String barcode = '3017620422004';
      final LocalDatabase localDatabase = _SilentMockLocalDatabase();
      final Product cachedProduct = Product(
        barcode: barcode,
        productName: 'Cached Product',
        statesTags: <String>['en:complete'],
      );
      final Completer<FetchedProduct> networkCompleter =
          Completer<FetchedProduct>();

      final ContinuousScanModel model = ContinuousScanModel()
        ..initForTesting(
          daoProduct: _FakeDaoProduct(
            localDatabase,
            <String, Product>{barcode: cachedProduct},
          ),
          daoProductList: _FakeDaoProductList(localDatabase),
        )
        ..queryBarcodeOverride = (_) => networkCompleter.future;

      await model.onScan(barcode);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(model.getBarcodeState(barcode), ScannedProductState.CACHED);

      networkCompleter.complete(FetchedProduct.found(cachedProduct));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(model.getBarcodeState(barcode), ScannedProductState.FOUND);
    },
  );
}
