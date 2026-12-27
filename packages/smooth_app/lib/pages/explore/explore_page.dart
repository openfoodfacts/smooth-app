import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_list_tile_card.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/additive_list_page.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

class _TaxonomyEntry {
  const _TaxonomyEntry({
    required this.icon,
    required this.label,
    required this.open,
  });

  final Widget icon;
  final String Function(AppLocalizations) label;
  final VoidCallback Function(BuildContext) open;
}

/// Screen that lets users pick a taxonomy to browse.
class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  static final List<_TaxonomyEntry> _taxonomies = <_TaxonomyEntry>[
    _TaxonomyEntry(
      icon: const icons.Lab(),
      label: (AppLocalizations appLocalizations) =>
          appLocalizations.explore_additives_title,
      open: (BuildContext context) => () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const AdditiveListPage(),
          ),
        );
      },
    ),
  ];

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
    final List<_TaxonomyEntry> filteredTaxonomies = normalizedQuery.isEmpty
        ? _taxonomies
        : _taxonomies
              .where(
                (_TaxonomyEntry entry) => entry
                    .label(appLocalizations)
                    .toLowerCase()
                    .contains(normalizedQuery),
              )
              .toList(growable: false);

    return SmoothScaffold(
      appBar: SmoothAppBar(
        leading: const SmoothBackButton(),
        title: Text(appLocalizations.explore_by_title),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
            child: SmoothTextFormField(
              type: TextFieldTypes.PLAIN_TEXT,
              controller: _searchController,
              hintText: appLocalizations.explore_search_taxonomy_hint,
              prefixIcon: const icons.Search(),
              onChanged: (String? value) =>
                  setState(() => _query = value ?? ''),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: SMALL_SPACE,
              ),
              itemCount: filteredTaxonomies.length,
              itemBuilder: (BuildContext context, int index) {
                final _TaxonomyEntry entry = filteredTaxonomies[index];
                return SmoothListTileCard.icon(
                  icon: entry.icon,
                  title: Text(entry.label(appLocalizations)),
                  onTap: entry.open(context),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
