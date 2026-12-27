import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/query/product_query.dart';

/// Configuration for a browsable taxonomy facet on the Explore by screen.
class TaxonomyFacet {
  const TaxonomyFacet({
    required this.label,
    required this.tagFilterType,
    required this.load,
  });

  final String Function(AppLocalizations) label;
  final TagFilterType tagFilterType;
  final Future<Map<String, String>> Function() load;
}

/// Builds a display label for a taxonomy entry from its localized [name] or
/// [tag].
String taxonomyLabel(Map<OpenFoodFactsLanguage, String>? name, String tag) =>
    _localizedValue(name) ?? tag;

/// Builds a display label such as `"E330 - Citric acid"` for an additive.
String additiveLabel(
  Map<OpenFoodFactsLanguage, String>? eNumber,
  Map<OpenFoodFactsLanguage, String>? name,
  String tag,
) {
  final String displayName = _localizedValue(name) ?? tag;
  final String? code = _localizedValue(eNumber);
  if (code == null) {
    return displayName;
  }
  final String normalizedCode = code.toUpperCase().startsWith('E')
      ? code
      : 'E$code';
  final String lowerName = displayName.toLowerCase();
  final String lowerCode = normalizedCode.toLowerCase();
  if (lowerName == lowerCode ||
      lowerName.startsWith('$lowerCode ') ||
      lowerName.startsWith('$lowerCode-')) {
    return displayName;
  }
  return '$normalizedCode - $displayName';
}

String? _localizedValue(Map<OpenFoodFactsLanguage, String>? values) {
  if (values == null || values.isEmpty) {
    return null;
  }
  final String? preferred = values[ProductQuery.getLanguage()];
  if (preferred != null && preferred.trim().isNotEmpty) {
    return preferred;
  }
  for (final String value in values.values) {
    if (value.trim().isNotEmpty) {
      return value;
    }
  }
  return null;
}

Future<Map<String, String>> _loadCategories() async {
  final Map<String, TaxonomyCategory>? result =
      await OpenFoodAPIClient.getTaxonomy<
        TaxonomyCategory,
        TaxonomyCategoryField
      >(
        TaxonomyCategoryQueryConfiguration.roots(
          languages: <OpenFoodFactsLanguage>[ProductQuery.getLanguage()],
          country: ProductQuery.getCountry(),
          fields: <TaxonomyCategoryField>[TaxonomyCategoryField.NAME],
        ),
      );
  if (result == null) {
    return <String, String>{};
  }
  return result.map<String, String>(
    (String tag, TaxonomyCategory category) =>
        MapEntry<String, String>(tag, taxonomyLabel(category.name, tag)),
  );
}

Future<Map<String, String>> _loadLabels() async {
  final Map<String, TaxonomyLabel>? result =
      await OpenFoodAPIClient.getTaxonomy<TaxonomyLabel, TaxonomyLabelField>(
        TaxonomyLabelQueryConfiguration.roots(
          languages: <OpenFoodFactsLanguage>[ProductQuery.getLanguage()],
          country: ProductQuery.getCountry(),
          fields: <TaxonomyLabelField>[TaxonomyLabelField.NAME],
        ),
      );
  if (result == null) {
    return <String, String>{};
  }
  return result.map<String, String>(
    (String tag, TaxonomyLabel label) =>
        MapEntry<String, String>(tag, taxonomyLabel(label.name, tag)),
  );
}

Future<Map<String, String>> _loadIngredients() async {
  final Map<String, TaxonomyIngredient>? result =
      await OpenFoodAPIClient.getTaxonomy<
        TaxonomyIngredient,
        TaxonomyIngredientField
      >(
        TaxonomyIngredientQueryConfiguration.roots(
          languages: <OpenFoodFactsLanguage>[ProductQuery.getLanguage()],
          country: ProductQuery.getCountry(),
          fields: <TaxonomyIngredientField>[TaxonomyIngredientField.NAME],
        ),
      );
  if (result == null) {
    return <String, String>{};
  }
  return result.map<String, String>(
    (String tag, TaxonomyIngredient ingredient) =>
        MapEntry<String, String>(tag, taxonomyLabel(ingredient.name, tag)),
  );
}

Future<Map<String, String>> _loadAdditives() async {
  final Map<String, TaxonomyAdditive> result = await fetchRootAdditives();
  return result.map<String, String>(
    (String tag, TaxonomyAdditive additive) => MapEntry<String, String>(
      tag,
      additiveLabel(additive.eNumber, additive.name, tag),
    ),
  );
}

/// Facets shown on the Explore by screen.
final List<TaxonomyFacet> exploreTaxonomyFacets = <TaxonomyFacet>[
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_categories_title,
    tagFilterType: TagFilterType.CATEGORIES,
    load: _loadCategories,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_labels_title,
    tagFilterType: TagFilterType.LABELS,
    load: _loadLabels,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_ingredients_title,
    tagFilterType: TagFilterType.INGREDIENTS,
    load: _loadIngredients,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_additives_title,
    tagFilterType: TagFilterType.ADDITIVES,
    load: _loadAdditives,
  ),
];
