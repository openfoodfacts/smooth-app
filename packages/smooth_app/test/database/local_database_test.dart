import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/database/dao_product.dart';

import '../tests_utils/product_seeding.dart';
import '../tests_utils/test_local_database.dart';

void main() {
  late TestLocalDatabase testDatabase;

  setUp(() async => testDatabase = await TestLocalDatabase.create());
  tearDown(() async => testDatabase.dispose());

  group('database initialization', () {
    test('creates the sqlite tables', () async {
      final List<Map<String, Object?>> rows = await testDatabase
          .localDatabase
          .database
          .query('sqlite_master', where: "type = 'table'");
      final List<Object?> tableNames = rows
          .map((Map<String, Object?> row) => row['name'])
          .toList();
      expect(
        tableNames,
        containsAll(<String>['gzipped_product', 'product_last_access']),
      );
    });

    test('initializes the hive DAOs', () async {
      await testDatabase.localDatabase.daoIntPut('some_key', 42);
      expect(testDatabase.localDatabase.daoIntGet('some_key'), 42);
    });

    test('starts without any product', () async {
      final DaoProduct dao = DaoProduct(testDatabase.localDatabase);
      expect(await dao.getAllKeys(), isEmpty);
    });

    test('creates a new empty database each time', () async {
      await seedProducts(testDatabase.localDatabase, createDummyProducts(1));
      await testDatabase.dispose();

      testDatabase = await TestLocalDatabase.create();

      final DaoProduct dao = DaoProduct(testDatabase.localDatabase);
      expect(await dao.getAllKeys(), isEmpty);
    });
  });

  group('product insertion and retrieval', () {
    test('retrieves a seeded product', () async {
      final Product product = createDummyProduct(
        '1234567890123',
        name: 'Chocolate',
        brands: 'Choco Inc.',
      );
      await seedProducts(testDatabase.localDatabase, <Product>[product]);

      final Product? retrieved = await DaoProduct(
        testDatabase.localDatabase,
      ).get('1234567890123');

      expect(retrieved, isNotNull);
      expect(retrieved!.barcode, '1234567890123');
      expect(retrieved.productName, 'Chocolate');
      expect(retrieved.brands, 'Choco Inc.');
      expect(retrieved.productType, ProductType.food);
    });

    test('returns null for an unknown barcode', () async {
      await seedProducts(testDatabase.localDatabase, createDummyProducts(1));

      expect(
        await DaoProduct(testDatabase.localDatabase).get('0000000000000'),
        isNull,
      );
    });

    test('replaces a product with the same barcode', () async {
      await seedProducts(testDatabase.localDatabase, <Product>[
        createDummyProduct('1234567890123', name: 'Old name'),
      ]);
      await seedProducts(testDatabase.localDatabase, <Product>[
        createDummyProduct('1234567890123', name: 'New name'),
      ]);

      final DaoProduct dao = DaoProduct(testDatabase.localDatabase);
      expect(await dao.getAllKeys(), <String>['1234567890123']);
      expect((await dao.get('1234567890123'))!.productName, 'New name');
    });

    test('retrieves multiple seeded products', () async {
      final List<Product> products = createDummyProducts(3);
      await seedProducts(testDatabase.localDatabase, products);

      final DaoProduct dao = DaoProduct(testDatabase.localDatabase);
      final List<String> barcodes = products
          .map((Product product) => product.barcode!)
          .toList();
      expect(await dao.getAllKeys(), unorderedEquals(barcodes));

      final Map<String, Product> retrieved = await dao.getAll(barcodes);
      expect(retrieved.keys, unorderedEquals(barcodes));
      for (final Product product in products) {
        expect(retrieved[product.barcode]!.productName, product.productName);
      }

      final Map<String, Product> partial = await dao.getAll(<String>[
        barcodes.first,
        '0000000000000',
      ]);
      expect(partial.keys, <String>[barcodes.first]);
    });

    test('seeds the onboarding sample product', () async {
      final Product sample = await seedSampleProduct(
        testDatabase.localDatabase,
      );

      final Product? retrieved = await DaoProduct(
        testDatabase.localDatabase,
      ).get(sample.barcode!);

      expect(retrieved, isNotNull);
      expect(retrieved!.barcode, sample.barcode);
      expect(retrieved.productName, sample.productName);
    });
  });
}
