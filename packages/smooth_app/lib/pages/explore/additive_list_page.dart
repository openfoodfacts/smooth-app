import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_list_tile_card.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/query/facet_product_query.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

final RegExp _eNumberDigitsPattern = RegExp(r'\d+');

/// Builds a display label such as `"E330 - Citric acid"` for an additive.
///
/// Prefers the name in [ProductQuery.getLanguage], falls back to any available
/// name, and then to [tag]. Prefixes the E-number when present.
String additiveLabel(String tag, TaxonomyAdditive additive) {
  final String name = _additiveName(tag, additive);
  final String? eNumber = _localizedValue(additive.eNumber);
  if (eNumber == null) {
    return name;
  }
  return '$eNumber - $name';
}

String _additiveName(String tag, TaxonomyAdditive additive) =>
    _localizedValue(additive.name) ?? tag;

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

int _compareByENumber(
  MapEntry<String, TaxonomyAdditive> a,
  MapEntry<String, TaxonomyAdditive> b,
) {
  final String? eA = _localizedValue(a.value.eNumber);
  final String? eB = _localizedValue(b.value.eNumber);
  if (eA == null && eB != null) {
    return 1;
  }
  if (eA != null && eB == null) {
    return -1;
  }
  if (eA != null && eB != null) {
    final int? numA = int.tryParse(
      _eNumberDigitsPattern.firstMatch(eA)?.group(0) ?? '',
    );
    final int? numB = int.tryParse(
      _eNumberDigitsPattern.firstMatch(eB)?.group(0) ?? '',
    );
    if (numA != null && numB != null && numA != numB) {
      return numA.compareTo(numB);
    }
    final int byString = eA.toLowerCase().compareTo(eB.toLowerCase());
    if (byString != 0) {
      return byString;
    }
  }
  return _additiveName(a.key, a.value).toLowerCase().compareTo(
    _additiveName(b.key, b.value).toLowerCase(),
  );
}

/// Screen listing root food additives sorted by E-number with live filtering.
class AdditiveListPage extends StatefulWidget {
  const AdditiveListPage({super.key, this.loadAdditives = fetchRootAdditives});

  final Future<Map<String, TaxonomyAdditive>> Function() loadAdditives;

  @override
  State<AdditiveListPage> createState() => _AdditiveListPageState();
}

class _AdditiveListPageState extends State<AdditiveListPage> {
  final TextEditingController _searchController = TextEditingController();
  late Future<Map<String, TaxonomyAdditive>> _additivesFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _additivesFuture = widget.loadAdditives();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return SmoothScaffold(
      appBar: SmoothAppBar(
        leading: const SmoothBackButton(),
        title: Text(appLocalizations.explore_additives_title),
      ),
      body: FutureBuilder<Map<String, TaxonomyAdditive>>(
        future: _additivesFuture,
        builder:
            (
              BuildContext context,
              AsyncSnapshot<Map<String, TaxonomyAdditive>> snapshot,
            ) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return EmptyScreenLayout(
                  icon: const icons.Milk.unhappy(),
                  title: appLocalizations.explore_additives_error_title,
                  explanation:
                      appLocalizations.explore_additives_error_explanation,
                );
              }
              final Map<String, TaxonomyAdditive> allAdditives =
                  snapshot.data ?? <String, TaxonomyAdditive>{};
              final List<MapEntry<String, TaxonomyAdditive>> entries =
                  filterAdditives(allAdditives, _query).entries.toList(
                    growable: false,
                  )..sort(_compareByENumber);

              return Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
                    child: SmoothTextFormField(
                      type: TextFieldTypes.PLAIN_TEXT,
                      controller: _searchController,
                      hintText: appLocalizations.explore_additives_search_hint,
                      prefixIcon: const icons.Search(),
                      onChanged: (String? value) =>
                          setState(() => _query = value ?? ''),
                    ),
                  ),
                  Expanded(
                    child: entries.isEmpty
                        ? EmptyScreenLayout(
                            icon: const icons.Search(),
                            title:
                                appLocalizations.explore_additives_empty_title,
                            explanation: appLocalizations
                                .explore_additives_empty_explanation,
                          )
                        : ListView.builder(
                            padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: SMALL_SPACE,
                            ),
                            itemCount: entries.length,
                            itemBuilder: (BuildContext context, int index) {
                              final MapEntry<String, TaxonomyAdditive> entry =
                                  entries[index];
                              final String tag = entry.key;
                              final TaxonomyAdditive additive = entry.value;
                              final String? eNumber = _localizedValue(
                                additive.eNumber,
                              );
                              return SmoothListTileCard.icon(
                                icon: const icons.Lab(),
                                title: Text(_additiveName(tag, additive)),
                                subtitle: eNumber != null
                                    ? Text(eNumber)
                                    : null,
                                onTap: () => _openAdditive(tag, additive),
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

  Future<void> _openAdditive(String tag, TaxonomyAdditive additive) async {
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    if (!mounted) {
      return;
    }
    await ProductQueryPageHelper.openBestChoice(
      productQuery: FacetProductQuery(
        TagFilterType.ADDITIVES,
        tag,
        productType: UserPreferences.getUserPreferencesSync().latestProductType,
        unwantedIngredients: userPreferences.getUnwantedIngredientTags(),
      ),
      localDatabase: context.read<LocalDatabase>(),
      name: additiveLabel(tag, additive),
      context: context,
    );
  }
}
