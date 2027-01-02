import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/taxonomy_facets.dart';
import 'package:smooth_app/pages/explore/taxonomy_list_page.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

/// Screen that lets users pick a taxonomy to browse.
class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final String normalizedQuery = _query.trim().toLowerCase();
    final List<TaxonomyFacet> filteredFacets = normalizedQuery.isEmpty
        ? exploreTaxonomyFacets
        : exploreTaxonomyFacets
              .where(
                (TaxonomyFacet facet) => facet
                    .label(appLocalizations)
                    .toLowerCase()
                    .contains(normalizedQuery),
              )
              .toList(growable: false);

    return SmoothScaffold(
      appBar: SmoothAppBar(
        leading: const SmoothBackButton(),
        title: Text(
          appLocalizations.explore_by_title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.all(LARGE_SPACE),
            child: SmoothTextFormField(
              type: TextFieldTypes.PLAIN_TEXT,
              controller: _searchController,
              hintText: appLocalizations.explore_search_taxonomy_hint,
              outlined: true,
              onChanged: (String? value) =>
                  setState(() => _query = value ?? ''),
            ),
          ),
          Expanded(
            child: filteredFacets.isEmpty
                ? Center(
                    child: SingleChildScrollView(
                      child: EmptyScreenLayout(
                        icon: const icons.Search(),
                        title: appLocalizations.explore_taxonomy_empty_title,
                        explanation:
                            appLocalizations.explore_taxonomy_empty_explanation,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredFacets.length,
                    itemBuilder: (BuildContext context, int index) {
                      final TaxonomyFacet facet = filteredFacets[index];
                      return ListTile(
                        contentPadding: const EdgeInsetsDirectional.symmetric(
                          horizontal: LARGE_SPACE,
                          vertical: VERY_SMALL_SPACE,
                        ),
                        title: Text(
                          facet.label(appLocalizations),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (BuildContext context) =>
                                  TaxonomyListPage(facet),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
