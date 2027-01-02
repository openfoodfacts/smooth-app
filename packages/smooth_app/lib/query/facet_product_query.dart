import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/query/paged_product_query.dart';
import 'package:smooth_app/query/paged_search_product_query.dart';

/// Back-end query about a tag facet (e.g. an additive).
class FacetProductQuery extends PagedSearchProductQuery {
  FacetProductQuery(
    this.tagFilterType,
    this.tagName, {
    required super.productType,
    super.world,
    this.unwantedIngredients = const <String>[],
  });

  final TagFilterType tagFilterType;
  final String tagName;
  final List<String> unwantedIngredients;

  @override
  Parameter getParameter() => TagFilter.fromType(
    tagFilterType: tagFilterType,
    contains: true,
    tagName: tagName,
  );

  @override
  IngredientsUnwantedParameter getUnwantedIngredientsParameter() =>
      IngredientsUnwantedParameter(unwantedIngredients);

  @override
  ProductList getProductList() => ProductList.tagSearch(
    tagName,
    tagFilterType: tagFilterType,
    pageSize: pageSize,
    pageNumber: pageNumber,
    language: language,
    country: country,
    productType: productType,
  );

  @override
  String toString() =>
      'FacetProductQuery('
      '${tagFilterType.offTag}'
      ', "$tagName"'
      ', $pageSize'
      ', $pageNumber'
      ', $language'
      ', $country'
      ', $productType'
      ')';

  @override
  PagedProductQuery? getWorldQuery() => world
      ? null
      : FacetProductQuery(
          tagFilterType,
          tagName,
          productType: productType,
          world: true,
          unwantedIngredients: unwantedIngredients,
        );

  @override
  bool hasDifferentCountryWorldData() => true;
}
