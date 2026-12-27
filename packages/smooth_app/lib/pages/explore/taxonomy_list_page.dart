import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/taxonomy_facets.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/query/facet_product_query.dart';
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
  String _query = '';
  bool _openingFacet = false;

  @override
  void initState() {
    super.initState();
    _itemsFuture = widget.facet.load();
  }

  @override
  void dispose() {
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
              final List<MapEntry<String, String>> entries = filterTaxonomy(
                allItems,
                _query,
              ).entries.toList()..sort(_compareByLabel);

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
                      onChanged: (String? value) =>
                          setState(() => _query = value ?? ''),
                    ),
                  ),
                  Expanded(
                    child: entries.isEmpty
                        ? Center(
                            child: SingleChildScrollView(
                              child: EmptyScreenLayout(
                                icon: const icons.Search(),
                                title: appLocalizations
                                    .explore_taxonomy_empty_title,
                                explanation: appLocalizations
                                    .explore_taxonomy_empty_explanation,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: entries.length,
                            itemBuilder: (BuildContext context, int index) {
                              final MapEntry<String, String> entry =
                                  entries[index];
                              return ListTile(
                                contentPadding:
                                    const EdgeInsetsDirectional.symmetric(
                                      horizontal: LARGE_SPACE,
                                      vertical: VERY_SMALL_SPACE,
                                    ),
                                title: Text(
                                  entry.value,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.0,
                                  ),
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => _openFacet(entry.key, entry.value),
                              );
                            },
                          ),
                  ),
                ],
              );
            },
      ),
    );
  }

  Future<void> _openFacet(String tag, String label) async {
    if (_openingFacet) {
      return;
    }
    _openingFacet = true;
    try {
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      if (!mounted) {
        return;
      }
      await ProductQueryPageHelper.openBestChoice(
        productQuery: FacetProductQuery(
          widget.facet.tagFilterType,
          tag,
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
