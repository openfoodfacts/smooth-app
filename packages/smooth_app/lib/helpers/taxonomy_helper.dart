import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/query/product_query.dart';

/// Fetches root additives in the current query language.
Future<Map<String, TaxonomyAdditive>> fetchRootAdditives() async {
  final Map<String, TaxonomyAdditive>? result =
      await OpenFoodAPIClient.getTaxonomy<
        TaxonomyAdditive,
        TaxonomyAdditiveField
      >(
        TaxonomyAdditiveQueryConfiguration.roots(
          languages: <OpenFoodFactsLanguage>[ProductQuery.getLanguage()],
          country: ProductQuery.getCountry(),
          fields: <TaxonomyAdditiveField>[
            TaxonomyAdditiveField.NAME,
            TaxonomyAdditiveField.E_NUMBER,
          ],
        ),
      );
  return result ?? <String, TaxonomyAdditive>{};
}

/// Filters [labels] to entries whose display label or language-prefix-stripped
/// tag contains [query], ignoring case.
Map<String, String> filterTaxonomy(Map<String, String> labels, String query) {
  final String normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) {
    return Map<String, String>.from(labels);
  }
  return Map<String, String>.fromEntries(
    labels.entries.where((MapEntry<String, String> entry) {
      final int colonIndex = entry.key.indexOf(':');
      final String bareTag = colonIndex == -1
          ? entry.key
          : entry.key.substring(colonIndex + 1);
      return entry.value.toLowerCase().contains(normalizedQuery) ||
          bareTag.toLowerCase().contains(normalizedQuery);
    }),
  );
}
