import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/helpers/provider_helper.dart';
import 'package:smooth_app/pages/product/common/search_helper.dart';
import 'package:smooth_app/pages/product/common/search_preloaded_item.dart';
import 'package:smooth_app/pages/search/search_app_bar.dart';
import 'package:smooth_app/pages/search/search_field.dart';
import 'package:smooth_app/pages/search/search_history_view.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';
import 'package:smooth_app/widgets/will_pop_scope.dart';

/// The [SearchPage] screen.
/// It can opened directly with the [SearchPageExtra] constructor.
/// From GoRouter, the page is named [AppRoutes.SEARCH] and we need to pass a
/// [SearchPageExtra] object for extras.
class SearchPage extends StatefulWidget {
  const SearchPage(
    this.searchHelper, {
    this.preloadedList,
    this.autofocus = true,
    this.heroTag,
    this.backButtonType,
  });

  SearchPage.fromExtra(SearchPageExtra extra)
    : this(
        extra.searchHelper,
        preloadedList: extra.preloadedList,
        autofocus: extra.autofocus ?? true,
        heroTag: extra.heroTag,
        backButtonType: extra.backButtonType,
      );

  final SearchHelper searchHelper;
  final List<SearchPreloadedItem>? preloadedList;
  final bool autofocus;
  final String? heroTag;
  final BackButtonType? backButtonType;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class SearchPageExtra {
  const SearchPageExtra({
    required this.searchHelper,
    this.preloadedList,
    this.autofocus,
    this.heroTag,
    this.backButtonType,
  });

  final SearchHelper searchHelper;
  final List<SearchPreloadedItem>? preloadedList;

  /// If not passed, will default to [false]
  final bool? autofocus;
  final String? heroTag;

  final BackButtonType? backButtonType;
}

class _SearchPageState extends State<SearchPage> {
  // https://github.com/openfoodfacts/smooth-app/pull/2219
  final TextEditingController _searchTextController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void dispose() {
    _searchTextController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope2(
      onWillPop: () async {
        /// For the world view, we need to intercept the back button from here
        /// See below for the custom [Navigator]
        if (widget.searchHelper.value != null) {
          setState(() => widget.searchHelper.value = null);
          return (false, null);
        }
        return (true, null);
      },
      child: MultiProvider(
        providers: <ChangeNotifierProvider<dynamic>>[
          ChangeNotifierProvider<TextEditingController>.value(
            value: _searchTextController,
          ),
          ChangeNotifierProvider<SearchHelper>.value(
            value: widget.searchHelper,
          ),
        ],
        child: SmoothScaffold(
          backgroundColor: context.lightTheme()
              ? context.extension<SmoothColorsThemeExtension>().primaryLight
              : null,
          appBar: SearchAppBar(
            searchBar: ValueNotifierListener<SearchHelper, SearchQuery?>(
              listener: _onSearchChanged,
              child: SearchField(
                autofocus: widget.autofocus,
                focusNode: _searchFocusNode,
                searchHelper: widget.searchHelper,
                heroTag: widget.heroTag,
                height: 42.0,
              ),
            ),
            backButtonType: widget.backButtonType,
          ),
          body: Consumer<SearchHelper>(
            builder: (BuildContext context, SearchHelper searchHelper, _) {
              /// Show the history when there is no search
              if (searchHelper.value == null) {
                final List<SearchPreloadedItem>? preloadedItems =
                    searchHelper.preloadedItems;
                return SearchHistoryView(
                  key: preloadedItems == null
                      ? null
                      : ObjectKey(preloadedItems),
                  focusNode: _searchFocusNode,
                  onTap: (String query) =>
                      widget.searchHelper.searchWithController(
                        context,
                        query,
                        _searchTextController,
                        _searchFocusNode,
                      ),
                  searchHelper: widget.searchHelper,
                  preloadedList:
                      preloadedItems ??
                      widget.preloadedList ??
                      <SearchPreloadedItem>[],
                );
              } else {
                /// A custom [Navigator] is used to intercept the World
                /// results to be embedded in this part of the screen and
                /// not on a new one.
                return Navigator(
                  key: _navigatorKey,
                  pages: <MaterialPage<dynamic>>[
                    MaterialPage<void>(child: searchHelper.value!.widget),
                  ],
                  onDidRemovePage: (_) {
                    /// Mandatory to provide this method
                    /// The event is intercepted by the [WillPopScope2]
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }

  void _onSearchChanged(
    BuildContext context,
    SearchQuery? oldValue,
    SearchQuery? value,
  ) {
    if (value != null && _searchTextController.text != value.search) {
      /// Update the search field when an history item is selected
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _searchTextController.text = value.search;
        }
      });
    } else if (oldValue != null) {
      /// If we were on the world results, ensure to go back to
      /// the main list of results
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navigatorKey.currentState?.popUntil((Route<dynamic> route) {
          return route.isFirst;
        });
      });
    }
  }
}
