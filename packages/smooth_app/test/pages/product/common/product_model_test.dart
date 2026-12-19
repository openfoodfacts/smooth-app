import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/pages/product/common/product_loading_status.dart';
import 'package:smooth_app/pages/product/common/product_model.dart';

import '../../../tests_utils/product_seeding.dart';
import '../../../tests_utils/test_local_database.dart';

Future<void> _waitUntilLoaded(ProductModel model) async {
  if (model.loadingStatus == ProductLoadingStatus.LOADED) {
    return;
  }
  final Completer<void> completer = Completer<void>();
  void listener() {
    if (model.loadingStatus == ProductLoadingStatus.LOADED &&
        !completer.isCompleted) {
      completer.complete();
    }
  }

  model.addListener(listener);
  try {
    await completer.future.timeout(const Duration(seconds: 10));
  } finally {
    model.removeListener(listener);
  }
}

void main() {
  late TestLocalDatabase testDatabase;

  setUp(() async => testDatabase = await TestLocalDatabase.create());
  tearDown(() async => testDatabase.dispose());

  group('ProductModel with a seeded database', () {
    test('loads a seeded product from the local database', () async {
      final Product product = createDummyProduct(
        '1234567890123',
        name: 'Chocolate',
      );
      await seedProducts(testDatabase.localDatabase, <Product>[product]);

      final ProductModel model = ProductModel(
        '1234567890123',
        testDatabase.localDatabase,
      );
      addTearDown(model.dispose);

      expect(model.loadingStatus, ProductLoadingStatus.LOADING);
      expect(model.product, isNull);

      await _waitUntilLoaded(model);
      model.setLocalUpToDate();

      expect(model.loadingStatus, ProductLoadingStatus.LOADED);
      expect(model.loadingError, isNull);
      expect(model.product, isNotNull);
      expect(model.product!.barcode, '1234567890123');
      expect(model.product!.productName, 'Chocolate');
    });

    test('loads multiple products', () async {
      final List<Product> products = createDummyProducts(3);
      await seedProducts(testDatabase.localDatabase, products);

      final List<ProductModel> models = <ProductModel>[
        for (final Product product in products)
          ProductModel(product.barcode!, testDatabase.localDatabase),
      ];
      for (final ProductModel model in models) {
        addTearDown(model.dispose);
      }

      for (final ProductModel model in models) {
        await _waitUntilLoaded(model);
        model.setLocalUpToDate();
      }

      for (int i = 0; i < products.length; i++) {
        expect(models[i].loadingStatus, ProductLoadingStatus.LOADED);
        expect(models[i].product!.barcode, products[i].barcode);
        expect(models[i].product!.productName, products[i].productName);
      }
    });

    test('loads the onboarding sample product', () async {
      final Product sample = await seedSampleProduct(
        testDatabase.localDatabase,
      );

      final ProductModel model = ProductModel(
        sample.barcode!,
        testDatabase.localDatabase,
      );
      addTearDown(model.dispose);

      await _waitUntilLoaded(model);
      model.setLocalUpToDate();

      expect(model.product!.barcode, sample.barcode);
      expect(model.product!.productName, sample.productName);
    });
  });
}
