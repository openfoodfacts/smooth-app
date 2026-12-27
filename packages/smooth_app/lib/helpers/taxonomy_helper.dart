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

/// Filters [additives] to entries whose name or E-number matches [query],
/// ignoring case.
Map<String, TaxonomyAdditive> filterAdditives(
  Map<String, TaxonomyAdditive> additives,
  String query,
) {
  final String normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) {
    return Map<String, TaxonomyAdditive>.from(additives);
  }
  return Map<String, TaxonomyAdditive>.fromEntries(
    additives.entries.where((MapEntry<String, TaxonomyAdditive> entry) {
      final TaxonomyAdditive additive = entry.value;
      return _matchesLocalizedValues(additive.name, normalizedQuery) ||
          _matchesLocalizedValues(additive.eNumber, normalizedQuery);
    }),
  );
}

bool _matchesLocalizedValues(
  Map<OpenFoodFactsLanguage, String>? values,
  String normalizedQuery,
) {
  if (values == null || values.isEmpty) {
    return false;
  }
  return values.values.any(
    (String value) => value.toLowerCase().contains(normalizedQuery),
  );
}
