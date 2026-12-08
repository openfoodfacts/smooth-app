import 'package:openfoodfacts/openfoodfacts.dart';

/// Links to Nutri-Patrol, the moderation tool of Open Food Facts.
class NutriPatrolHelper {
  const NutriPatrolHelper._();

  /// URL of the form to report a problem with a [product].
  ///
  /// [comment] prefills the comment of the form (e.g. what is wrong).
  static String getProductFlagUrl(Product product, {String? comment}) {
    final String? flavor = product.productType?.flavor.offTag;
    return Uri.https(
      'nutripatrol.openfoodfacts.org',
      '/flag/product/',
      <String, String>{
        'barcode': product.barcode ?? '',
        'source': 'mobile',
        'flavor': ?flavor,
        if (comment != null && comment.isNotEmpty) 'comment': comment,
      },
    ).toString();
  }
}

// TODO(monsieurtanuki): move code to off-dart
extension ProductTypeFlavorExtension on ProductType {
  Flavor get flavor => switch (this) {
    ProductType.food => Flavor.openFoodFacts,
    ProductType.beauty => Flavor.openBeautyFacts,
    ProductType.petFood => Flavor.openPetFoodFacts,
    ProductType.product => Flavor.openProductFacts,
  };
}
