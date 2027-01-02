import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_snackbar.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/taxonomy_facets.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/query/facet_product_query.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

final RegExp _leadingENumberDigitsPattern = RegExp(r'^E(\d+)');

int _compareByLabel(MapEntry<String, String> a, MapEntry<String, String> b) {
  final int? numA = int.tryParse(
    _leadingENumberDigitsPattern.firstMatch(a.value)?.group(1) ?? '',
  );
  final int? numB = int.tryParse(
    _leadingENumberDigitsPattern.firstMatch(b.value)?.group(1) ?? '',
  );
  if (numA != null && numB != null && numA != numB) {
    return numA.compareTo(numB);
  }
  return a.value.toLowerCase().compareTo(b.value.toLowerCase());
}

/// Screen listing entries for a single [TaxonomyFacet] with live filtering.
class TaxonomyListPage extends StatefulWidget {
  const TaxonomyListPage(this.facet, {super.key});

  final TaxonomyFacet facet;

  @override
  State<TaxonomyListPage> createState() => _TaxonomyListPageState();
}

class _TaxonomyListPageState extends State<TaxonomyListPage> {
  final TextEditingController _searchController = TextEditingController();
  late Future<Map<String, String>> _itemsFuture;
  AutocompleteManager? _autocompleteManager;
  Timer? _searchDebounce;
  String _query = '';
  List<String> _suggestions = <String>[];
  bool _loadingSuggestions = false;
  bool _suggestionsFailed = false;
  int _suggestionRequestId = 0;
  bool _openingFacet = false;

  @override
  void initState() {
    super.initState();
    _itemsFuture = widget.facet.load();
    if (widget.facet.usesRemoteSearch) {
      _autocompleteManager = AutocompleteManager(
        widget.facet.autocompleter ??
            TagTypeAutocompleter(
              tagType: widget.facet.tagType!,
              language: ProductQuery.getLanguage(),
              country: ProductQuery.getCountry(),
              user: ProductQuery.getReadUser(),
              limit: 25,
              uriHelper: ProductQuery.getUriProductHelper(
                productType:
                    UserPreferences.getUserPreferencesSync().latestProductType,
              ),
            ),
      );
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final String facetTitle = widget.facet.label(appLocalizations);

    return SmoothScaffold(
      appBar: SmoothAppBar(
        leading: const SmoothBackButton(),
        title: Text(
          facetTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<Map<String, String>>(
        future: _itemsFuture,
        builder:
            (
              BuildContext context,
              AsyncSnapshot<Map<String, String>> snapshot,
            ) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        EmptyScreenLayout(
                          icon: const icons.Milk.unhappy(),
                          title: appLocalizations.explore_taxonomy_error_title(
                            facetTitle.toLowerCase(),
                          ),
                          explanation: appLocalizations
                              .explore_taxonomy_error_explanation,
                        ),
                        const SizedBox(height: LARGE_SPACE),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _itemsFuture = widget.facet.load();
                            });
                          },
                          child: Text(appLocalizations.retry_button_label),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final Map<String, String> allItems =
                  snapshot.data ?? <String, String>{};
              final String trimmedQuery = _query.trim();
              final bool useRemoteResults =
                  widget.facet.usesRemoteSearch && trimmedQuery.isNotEmpty;
              final List<MapEntry<String, String>> entries = useRemoteResults
                  ? const <MapEntry<String, String>>[]
                  : (filterTaxonomy(allItems, _query).entries.toList()
                      ..sort(_compareByLabel));

              return Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsetsDirectional.all(LARGE_SPACE),
                    child: SmoothTextFormField(
                      type: TextFieldTypes.PLAIN_TEXT,
                      controller: _searchController,
                      hintText: appLocalizations.explore_taxonomy_search_hint(
                        facetTitle.toLowerCase(),
                      ),
                      outlined: true,
                      onChanged: _onQueryChanged,
                    ),
                  ),
                  Expanded(
                    child: useRemoteResults
                        ? _buildSuggestionsList(
                            appLocalizations,
                            facetTitle,
                            trimmedQuery,
                          )
                        : _buildLocalList(appLocalizations, entries),
                  ),
                ],
              );
            },
      ),
    );
  }

  Widget _buildLocalList(
    AppLocalizations appLocalizations,
    List<MapEntry<String, String>> entries,
  ) {
    if (entries.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyScreenLayout(
            icon: const icons.Search(),
            title: appLocalizations.explore_taxonomy_empty_title,
            explanation: appLocalizations.explore_taxonomy_empty_explanation,
          ),
        ),
      );
    }
    return ListView.builder(
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        final MapEntry<String, String> entry = entries[index];
        return _buildRow(
          entry.value,
          onTap: () => _openFacet(entry.key, entry.value),
        );
      },
    );
  }

  Widget _buildSuggestionsList(
    AppLocalizations appLocalizations,
    String facetTitle,
    String trimmedQuery,
  ) {
    if (_loadingSuggestions) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_suggestionsFailed) {
      return Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              EmptyScreenLayout(
                icon: const icons.Milk.unhappy(),
                title: appLocalizations.explore_taxonomy_error_title(
                  facetTitle.toLowerCase(),
                ),
                explanation:
                    appLocalizations.explore_taxonomy_error_explanation,
              ),
              const SizedBox(height: LARGE_SPACE),
              ElevatedButton(
                onPressed: () {
                  final int requestId = ++_suggestionRequestId;
                  setState(() {
                    _loadingSuggestions = true;
                    _suggestionsFailed = false;
                  });
                  _fetchSuggestions(trimmedQuery, requestId);
                },
                child: Text(appLocalizations.retry_button_label),
              ),
            ],
          ),
        ),
      );
    }
    if (_suggestions.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyScreenLayout(
            icon: const icons.Search(),
            title: appLocalizations.explore_taxonomy_empty_title,
            explanation: appLocalizations.explore_taxonomy_empty_explanation,
          ),
        ),
      );
    }
    return ListView.builder(
      itemCount: _suggestions.length,
      itemBuilder: (BuildContext context, int index) {
        final String suggestion = _suggestions[index];
        return _buildRow(
          suggestion,
          onTap: () => _openFacet(null, suggestion, isSuggestion: true),
        );
      },
    );
  }

  Widget _buildRow(String label, {required VoidCallback onTap}) => ListTile(
    contentPadding: const EdgeInsetsDirectional.symmetric(
      horizontal: LARGE_SPACE,
      vertical: VERY_SMALL_SPACE,
    ),
    title: Text(
      label,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
    ),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );

  void _onQueryChanged(String? value) {
    final String nextQuery = value ?? '';
    setState(() => _query = nextQuery);
    if (_autocompleteManager == null) {
      return;
    }
    _searchDebounce?.cancel();
    final int requestId = ++_suggestionRequestId;
    final String trimmed = nextQuery.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _suggestions = <String>[];
        _loadingSuggestions = false;
        _suggestionsFailed = false;
      });
      return;
    }
    setState(() {
      _loadingSuggestions = true;
      _suggestionsFailed = false;
    });
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      _fetchSuggestions(trimmed, requestId);
    });
  }

  Future<void> _fetchSuggestions(String query, int requestId) async {
    final AutocompleteManager? manager = _autocompleteManager;
    if (manager == null) {
      return;
    }
    try {
      final List<String> results = await manager.getSuggestions(query);
      if (!mounted ||
          requestId != _suggestionRequestId ||
          _query.trim() != query) {
        return;
      }
      setState(() {
        _suggestions = results;
        _loadingSuggestions = false;
        _suggestionsFailed = false;
      });
    } catch (_) {
      if (!mounted ||
          requestId != _suggestionRequestId ||
          _query.trim() != query) {
        return;
      }
      setState(() {
        _suggestions = <String>[];
        _loadingSuggestions = false;
        _suggestionsFailed = true;
      });
    }
  }

  Future<String?> _resolveSuggestionTag(
    String suggestion,
    ProductType productType,
  ) async {
    final Future<String?> Function(String)? resolver = widget.facet.resolveTag;
    if (resolver != null) {
      return resolver(suggestion);
    }
    final MaybeError<Map<String, String>> result =
        await OpenFoodAPIClient.getCanonicalTags(
          widget.facet.tagType!,
          localizedNames: <String>[suggestion],
          language: ProductQuery.getLanguage(),
          uriHelper: ProductQuery.getUriProductHelper(productType: productType),
        );
    if (result.isError) {
      return null;
    }
    final String? canonicalTag = result.value[suggestion];
    if (canonicalTag == null || canonicalTag.trim().isEmpty) {
      return null;
    }
    return canonicalTag;
  }

  Future<void> _openFacet(
    String? tag,
    String label, {
    bool isSuggestion = false,
  }) async {
    if (_openingFacet) {
      return;
    }
    _openingFacet = true;
    try {
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      String? resolvedTag = tag;
      if (isSuggestion) {
        try {
          resolvedTag = await _resolveSuggestionTag(
            label,
            userPreferences.latestProductType,
          );
        } catch (_) {
          resolvedTag = null;
        }
        if (resolvedTag == null) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SmoothFloatingSnackbar(
                content: Text(AppLocalizations.of(context).error_occurred),
              ),
            );
          }
          return;
        }
      }
      if (!mounted || resolvedTag == null) {
        return;
      }
      await ProductQueryPageHelper.openBestChoice(
        productQuery: FacetProductQuery(
          widget.facet.tagFilterType,
          resolvedTag,
          productType: userPreferences.latestProductType,
          unwantedIngredients: userPreferences.getUnwantedIngredientTags(),
        ),
        localDatabase: context.read<LocalDatabase>(),
        name: label,
        context: context,
        editableTitle: false,
      );
    } finally {
      _openingFacet = false;
    }
  }
}
