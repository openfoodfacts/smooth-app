import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/common/search_preloaded_item.dart';

typedef SearchQueryCallback = void Function(String query);

/// Common "text-field + history" search helper.
/// Will emit a [SearchQuery] when a search is performed.
/// By default (with the [null] value), the history will be displayed.
abstract class SearchHelper extends ValueNotifier<SearchQuery?> {
  SearchHelper() : super(null);

  /// Action to perform for a search.
  @protected
  void search(
    BuildContext context,
    String query, {
    required SearchQueryCallback searchQueryCallback,
  });

  /// Key for [DaoStringList], used to store the latest X queries.
  @protected
  String get historyKey;

  /// Hint text for the search field.
  String getHintText(AppLocalizations appLocalizations);

  /// A small message that will be displayed below the search bar
  String getHelpText(AppLocalizations appLocalizations);

  /// An optional leading widget for the search bar.
  Widget? getLeadingWidget(BuildContext context) => null;

  String? getPreloadedItemsTitle(AppLocalizations appLocalizations) => null;

  List<SearchPreloadedItem>? get preloadedItems => null;

  Widget? getPreloadedItemsTitleIcon() => null;

  Widget? getQueriesTitleIcon() => null;

  bool get showPasteFromClipboard => true;

  /// Returns all the previous queries, in reverse order.
  List<String> getAllQueries(LocalDatabase localDatabase) =>
      DaoStringList(localDatabase).getAll(historyKey).reversed.toList();

  /// Adds a query to the history.
  Future<void> addQuery(
    LocalDatabase localDatabase,
    String query,
  ) async => DaoStringList(localDatabase).add(historyKey, query);

  /// Removes a query from the history.
  Future<bool> removeQuery(
    LocalDatabase localDatabase,
    String query,
  ) async => DaoStringList(localDatabase).remove(historyKey, query);

  /// Typical search when we have a controller+focus.
  void searchWithController(
    BuildContext context,
    String query,
    TextEditingController controller,
    FocusNode focusNode,
  ) => search(
    context,
    query,
    searchQueryCallback: (String query) {
      controller.text = query;
      focusNode.requestFocus();
    },
  );
}

class SearchQuery {
  const SearchQuery({required this.search, required this.widget})
    : assert(search.length > 0);

  final String search;
  final Widget widget;
}
