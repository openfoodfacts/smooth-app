import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/query/product_query.dart';

/// Configuration for a browsable taxonomy facet on the Explore by screen.
class TaxonomyFacet {
  const TaxonomyFacet({
    required this.label,
    required this.tagFilterType,
    required this.load,
    this.tagType,
    this.autocompleter,
    this.resolveTag,
  });

  final String Function(AppLocalizations) label;
  final TagFilterType tagFilterType;
  final Future<Map<String, String>> Function() load;

  /// When set, non-empty search queries use [AutocompleteManager] suggestions
  /// instead of filtering the loaded root entries locally.
  final TagType? tagType;

  /// Optional override for fetching suggestions (used in tests).
  final Autocompleter? autocompleter;

  /// Optional override for resolving a suggestion string to a canonical tag
  /// (used in tests).
  final Future<String?> Function(String suggestion)? resolveTag;

  bool get usesRemoteSearch => tagType != null;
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
  final RegExp codePrefix = RegExp(
    '^${RegExp.escape(lowerCode)}[a-z]*(?:[\\s-]|\$)',
  );
  if (codePrefix.hasMatch(lowerName)) {
    return displayName;
  }
  return '$normalizedCode - $displayName';
}

List<OpenFoodFactsLanguage> _taxonomyLanguages() {
  final OpenFoodFactsLanguage language = ProductQuery.getLanguage();
  if (language == OpenFoodFactsLanguage.ENGLISH) {
    return <OpenFoodFactsLanguage>[language];
  }
  return <OpenFoodFactsLanguage>[language, OpenFoodFactsLanguage.ENGLISH];
}

String? _localizedValue(Map<OpenFoodFactsLanguage, String>? values) {
  if (values == null || values.isEmpty) {
    return null;
  }
  final String? preferred = values[ProductQuery.getLanguage()];
  if (preferred != null && preferred.trim().isNotEmpty) {
    return preferred;
  }
  final String? english = values[OpenFoodFactsLanguage.ENGLISH];
  if (english != null && english.trim().isNotEmpty) {
    return english;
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
          languages: _taxonomyLanguages(),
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
          languages: _taxonomyLanguages(),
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
          languages: _taxonomyLanguages(),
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
  final Map<String, TaxonomyAdditive>? result =
      await OpenFoodAPIClient.getTaxonomy<
        TaxonomyAdditive,
        TaxonomyAdditiveField
      >(
        TaxonomyAdditiveQueryConfiguration.roots(
          languages: _taxonomyLanguages(),
          country: ProductQuery.getCountry(),
          includeChildren: true,
          fields: <TaxonomyAdditiveField>[
            TaxonomyAdditiveField.NAME,
            TaxonomyAdditiveField.E_NUMBER,
          ],
        ),
      );
  if (result == null) {
    return <String, String>{};
  }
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
    tagType: TagType.CATEGORIES,
    load: _loadCategories,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_labels_title,
    tagFilterType: TagFilterType.LABELS,
    tagType: TagType.LABELS,
    load: _loadLabels,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_ingredients_title,
    tagFilterType: TagFilterType.INGREDIENTS,
    tagType: TagType.INGREDIENTS,
    load: _loadIngredients,
  ),
  TaxonomyFacet(
    label: (AppLocalizations l10n) => l10n.explore_additives_title,
    tagFilterType: TagFilterType.ADDITIVES,
    load: _loadAdditives,
  ),
];
