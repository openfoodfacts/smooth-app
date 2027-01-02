import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/locations/favorite_location_helper.dart';
import 'package:smooth_app/pages/locations/location_query_page.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';
import 'package:smooth_app/pages/locations/search_location_preloaded_item.dart';
import 'package:smooth_app/pages/product/common/search_helper.dart';
import 'package:smooth_app/pages/search/search_page.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';

/// Search helper dedicated to location search.
class SearchLocationHelper extends SearchHelper {
  SearchLocationHelper._(this._preloadedItems);

  List<SearchLocationPreloadedItem> _preloadedItems;
  int _searchGeneration = 0;

  @override
  List<SearchLocationPreloadedItem> get preloadedItems => _preloadedItems;

  /// Only the price entry flow records the returned store as a selection.
  static Future<OsmLocation?> pick(BuildContext context) async {
    final List<SearchLocationPreloadedItem> items = await _loadItems(
      context.read<LocalDatabase>(),
    );
    if (!context.mounted) {
      return null;
    }
    final SearchLocationHelper helper = SearchLocationHelper._(items);
    return Navigator.push<OsmLocation>(
      context,
      MaterialPageRoute<OsmLocation>(
        builder: (BuildContext context) => SearchPage(
          helper,
          autofocus: false,
          backButtonType: BackButtonType.close,
        ),
      ),
    );
  }

  static Future<List<SearchLocationPreloadedItem>> _loadItems(
    LocalDatabase database,
  ) async => <SearchLocationPreloadedItem>[
    for (final OsmLocation location
        in await FavoriteLocationHelper().getSearchLocations(database))
      SearchLocationPreloadedItem(location, popFirst: false),
  ];

  @override
  String get historyKey => DaoStringList.keySearchLocationHistory;

  @override
  String getHintText(AppLocalizations appLocalizations) =>
      appLocalizations.search_store;

  @override
  String getHelpText(AppLocalizations appLocalizations) =>
      appLocalizations.search_store_help;

  @override
  String getPreloadedItemsTitle(AppLocalizations appLocalizations) =>
      appLocalizations.search_history_locations;

  @override
  Widget getPreloadedItemsTitleIcon() => const icons.Search.history();

  @override
  Widget getQueriesTitleIcon() => const icons.History();

  @override
  bool get showPasteFromClipboard => false;

  @override
  Widget? getLeadingWidget(BuildContext context) {
    final SmoothColorsThemeExtension theme = context
        .extension<SmoothColorsThemeExtension>();

    return AspectRatio(
      aspectRatio: 1.0,
      child: Ink(
        decoration: ShapeDecoration(
          shape: const CircleBorder(),
          color: theme.primaryMedium,
        ),
        child: const icons.World.location(),
      ),
    );
  }

  @override
  Future<void> search(
    BuildContext context,
    String query, {
    required SearchQueryCallback searchQueryCallback,
  }) async {
    query = query.trim();
    if (query.isEmpty) {
      return;
    }

    final LocalDatabase localDatabase = context.read<LocalDatabase>();
    addQuery(localDatabase, query);

    final int generation = ++_searchGeneration;
    final ModalRoute<dynamic>? pickerRoute = ModalRoute.of(context);
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            LocationQueryPage(query: query, editableAppBarTitle: true),
      ),
    );
    if (!context.mounted || pickerRoute?.isActive != true) {
      return;
    }
    final List<SearchLocationPreloadedItem> items;
    try {
      items = await _loadItems(localDatabase);
    } catch (_) {
      if (context.mounted &&
          pickerRoute?.isCurrent == true &&
          generation == _searchGeneration) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).error)),
        );
      }
      return;
    }
    if (context.mounted &&
        pickerRoute?.isActive == true &&
        generation == _searchGeneration) {
      // Keep unpinned rows for undo until this picker closes. Explicitly
      // deleted rows have already been removed from _preloadedItems.
      _preloadedItems = <String, SearchLocationPreloadedItem>{
        for (final SearchLocationPreloadedItem item in _preloadedItems)
          item.osmLocation.primaryKey: item,
        for (final SearchLocationPreloadedItem item in items)
          item.osmLocation.primaryKey: item,
      }.values.toList();
      notifyListeners();
    }
  }
}
