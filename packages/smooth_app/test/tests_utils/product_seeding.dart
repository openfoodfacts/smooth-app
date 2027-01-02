import 'package:flutter/services.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/onboarding_data_product.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/local_database.dart';

/// Creates a minimalist dummy [Product].
///
/// Very few fields are displayed in the product lists, so that's enough.
Product createDummyProduct(String barcode, {String? name, String? brands}) =>
    Product(
      barcode: barcode,
      productName: name ?? 'Product $barcode',
      brands: brands ?? 'Brand $barcode',
    );

/// Creates [count] dummy products, with barcodes `1000000000001`, etc.
List<Product> createDummyProducts(int count) => <Product>[
  for (int i = 1; i <= count; i++)
    createDummyProduct('${1000000000000 + i}', name: 'Product $i'),
];

/// Stores [products] in the local database, through [DaoProduct].
Future<void> seedProducts(
  LocalDatabase localDatabase,
  Iterable<Product> products,
) async => DaoProduct(localDatabase).putAll(
  products,
  OpenFoodFactsLanguage.ENGLISH,
  productType: ProductType.food,
);

/// Stores the onboarding sample product (`sample_product_data.json`).
///
/// Returns the stored product.
Future<Product> seedSampleProduct(LocalDatabase localDatabase) async {
  final Product product = await OnboardingDataProduct.forProduct(
    localDatabase,
  ).getData(rootBundle);
  await seedProducts(localDatabase, <Product>[product]);
  return product;
}
