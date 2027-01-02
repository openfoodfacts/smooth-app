import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/data_models/product_list_supplier.dart';
import 'package:smooth_app/data_models/product_query_model.dart';
import 'package:smooth_app/query/paged_product_query.dart';

import '../tests_utils/local_database_mock.dart';

class _FakePagedProductQuery extends PagedProductQuery {
  _FakePagedProductQuery() : super(productType: ProductType.food, world: true);

  @override
  AbstractQueryConfiguration getQueryConfiguration() =>
      throw UnimplementedError();

  @override
  ProductList getProductList() => ProductList.keywordSearch(
    'test',
    pageSize: pageSize,
    pageNumber: pageNumber,
    language: language,
    country: country,
    productType: productType,
  );
}

class _FakeNetworkSupplier extends ProductListSupplier {
  _FakeNetworkSupplier(
    super.productQuery,
    super.localDatabase, {
    required this.onLoad,
  });

  final Future<String?> Function(_FakeNetworkSupplier supplier) onLoad;

  @override
  Future<String?> asyncLoad() => onLoad(this);

  @override
  ProductListSupplier? getRefreshSupplier() => null;

  @override
  Future<void> clearBeyondTopPage() async {
    productQuery.toTopPage();
  }
}

class _FakeCachedSupplier extends ProductListSupplier {
  _FakeCachedSupplier(
    super.productQuery,
    super.localDatabase, {
    required this.cachedBarcodes,
    required this.cachedTotalSize,
    required this.refreshSupplier,
  });

  final List<String> cachedBarcodes;
  final int cachedTotalSize;
  final ProductListSupplier refreshSupplier;

  @override
  Future<String?> asyncLoad() async {
    final ProductList page1 = productQuery.getProductList();
    page1.set(cachedBarcodes);
    page1.totalSize = cachedTotalSize;
    partialProductList.add(page1);
    productQuery.toNextPage();
    return null;
  }

  @override
  ProductListSupplier? getRefreshSupplier() => refreshSupplier;

  @override
  Future<void> clearBeyondTopPage() async {
    productQuery.toTopPage();
  }
}

void main() {
  group('ProductQueryModel', () {
    test(
      'retains totalSize on cache-to-network failure and resets to 0 on empty '
      'refresh',
      () async {
        final _FakePagedProductQuery query = _FakePagedProductQuery();
        final MockLocalDatabase db = MockLocalDatabase();
        bool returnEmpty = false;
        final _FakeNetworkSupplier networkSupplier = _FakeNetworkSupplier(
          query,
          db,
          onLoad: (_FakeNetworkSupplier supplier) async {
            if (!returnEmpty) {
              return 'network error';
            }
            supplier.partialProductList.clear();
            return null;
          },
        );
        final _FakeCachedSupplier cachedSupplier = _FakeCachedSupplier(
          query,
          db,
          cachedBarcodes: <String>['111', '222'],
          cachedTotalSize: 50,
          refreshSupplier: networkSupplier,
        );

        final ProductQueryModel model = ProductQueryModel(cachedSupplier);
        await Future<void>.delayed(Duration.zero);

        expect(model.displayBarcodes, <String>['111', '222']);
        expect(model.totalSize, 50);

        expect(await model.loadNextPage(), isFalse);
        expect(model.displayBarcodes, <String>['111', '222']);
        expect(model.totalSize, 50);

        returnEmpty = true;
        expect(await model.loadFromTop(), isTrue);
        expect(model.displayBarcodes, isEmpty);
        expect(model.totalSize, 0);
      },
    );

    test(
      'restores previous supplier and page number when loadFromTop fails',
      () async {
        final _FakePagedProductQuery query = _FakePagedProductQuery();
        final MockLocalDatabase db = MockLocalDatabase();
        final _FakeNetworkSupplier networkSupplier = _FakeNetworkSupplier(
          query,
          db,
          onLoad: (_) async => 'offline',
        );
        final _FakeCachedSupplier cachedSupplier = _FakeCachedSupplier(
          query,
          db,
          cachedBarcodes: <String>['cached-1'],
          cachedTotalSize: 25,
          refreshSupplier: networkSupplier,
        );

        final ProductQueryModel model = ProductQueryModel(cachedSupplier);
        await Future<void>.delayed(Duration.zero);
        expect(model.supplier, cachedSupplier);
        expect(model.supplier.productQuery.pageNumber, 2);

        expect(await model.loadFromTop(), isFalse);
        expect(model.supplier, cachedSupplier);
        expect(model.supplier.productQuery.pageNumber, 2);
        expect(model.totalSize, 25);
      },
    );
  });
}
