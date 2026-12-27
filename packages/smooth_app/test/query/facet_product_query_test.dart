import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/query/facet_product_query.dart';

void main() {
  test('Facet search results come without knowledge panels', () {
    final AbstractQueryConfiguration configuration = FacetProductQuery(
      TagFilterType.ADDITIVES,
      'en:e330',
      productType: ProductType.food,
      world: true,
    ).getQueryConfiguration();
    final String fields = configuration.getParametersMap()['fields']!;

    expect(fields, isNot(contains('knowledge_panels')));
    expect(fields, contains('attribute_groups'));
    expect(fields, contains('image_front_url'));
  });

  test('Facet search parameters carry tag filter values for additives', () {
    final AbstractQueryConfiguration configuration = FacetProductQuery(
      TagFilterType.ADDITIVES,
      'en:e330',
      productType: ProductType.food,
      world: true,
    ).getQueryConfiguration();
    final Map<String, String> parameters = configuration.getParametersMap();

    expect(parameters['tagtype_0'], equals('additives'));
    expect(parameters['tag_contains_0'], equals('contains'));
    expect(parameters['tag_0'], equals('en:e330'));
  });

  test('getProductList returns an HTTP_SEARCH_TAG product list', () {
    final FacetProductQuery query = FacetProductQuery(
      TagFilterType.ADDITIVES,
      'en:e330',
      productType: ProductType.food,
      world: true,
    );
    final ProductList productList = query.getProductList();

    expect(productList.listType, equals(ProductListType.HTTP_SEARCH_TAG));
    expect(productList.listType.key, equals('http/search/tag'));
    expect(productList.parameters, equals('en:e330'));
    expect(productList.getParametersKey(), contains('en:e330'));
  });

  test('getWorldQuery returns null when already in world mode', () {
    final FacetProductQuery query = FacetProductQuery(
      TagFilterType.ADDITIVES,
      'en:e330',
      productType: ProductType.food,
      world: true,
    );

    expect(query.getWorldQuery(), isNull);
    expect(query.hasDifferentCountryWorldData(), isTrue);
  });

  test('toString includes tag filter type and tag name', () {
    final FacetProductQuery query = FacetProductQuery(
      TagFilterType.ADDITIVES,
      'en:e330',
      productType: ProductType.food,
      world: true,
    );

    expect(query.toString(), startsWith('FacetProductQuery('));
    expect(query.toString(), contains('additives'));
    expect(query.toString(), contains('"en:e330"'));
  });
}
