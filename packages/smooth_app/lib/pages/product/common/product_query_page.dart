import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_card_template.dart';
import 'package:smooth_app/data_models/product_list_supplier.dart';
import 'package:smooth_app/data_models/product_query_model.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/animations/smooth_reveal_animation.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/generic_lib/loading_dialog.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_error_card.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/personalized_ranking_page.dart';
import 'package:smooth_app/pages/preferences/country_selector/country.dart';
import 'package:smooth_app/pages/product/common/loading_status.dart';
import 'package:smooth_app/pages/product/common/product_list_item_simple.dart';
import 'package:smooth_app/pages/product/common/product_query_page_helper.dart';
import 'package:smooth_app/pages/product/common/search_app_bar_title.dart';
import 'package:smooth_app/pages/product/common/search_empty_screen.dart';
import 'package:smooth_app/pages/product/common/search_loading_screen.dart';
import 'package:smooth_app/pages/product/query_results_banner.dart';
import 'package:smooth_app/query/paged_product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/ranking_floating_action_button.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';
import 'package:smooth_app/widgets/text/text_highlighter.dart';

/// A page that can be used like a screen, if [includeAppBar] is true.
/// Otherwise, it can be embedded in another screen.
class ProductQueryPage extends StatefulWidget {
  const ProductQueryPage({
    required this.productListSupplier,
    required this.name,
    this.includeAppBar = true,
    this.searchResult = true,
    this.editableTitle = true,
  });

  final ProductListSupplier productListSupplier;
  final String name;
  final bool includeAppBar;
  final bool searchResult;
  final bool editableTitle;

  @override
  State<ProductQueryPage> createState() => _ProductQueryPageState();
}

class _ProductQueryPageState extends State<ProductQueryPage>
    with TraceableClientMixin {
  static const int _OVERSCROLL_TEMPLATE_COUNT = 3;
  static const double _FOOTER_BOTTOM_FAB_CLEARANCE = 60.0;

  bool _showBackToTopButton = false;
  bool _nextPageFailed = false;
  late ScrollController _scrollController;

  late ProductQueryModel _model;
  late OpenFoodFactsCountry? _country;

  @override
  String get actionName => 'Opened search_page';

  @override
  void initState() {
    super.initState();
    _model = _getModel(widget.productListSupplier);
    _country = widget.productListSupplier.productQuery.country;
    _scrollController = ScrollController()
      ..addListener(() {
        // Also checking for the value of [_showBackToTopButton] to not rebuild
        // on every scroll call
        if (_scrollController.offset >= 400) {
          if (!_showBackToTopButton) {
            _showBackToTopButton = true;
            if (mounted) {
              setState(() {});
            }
          }
        } else if (_showBackToTopButton) {
          _showBackToTopButton = false;
          if (mounted) {
            setState(() {});
          }
        }
      });
  }

  @override
  void didUpdateWidget(ProductQueryPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.productListSupplier != widget.productListSupplier) {
      _model = _getModel(widget.productListSupplier);
      _country = widget.productListSupplier.productQuery.country;
      _nextPageFailed = false;
      _loadingNext = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final Size screenSize = MediaQuery.sizeOf(context);
    final ThemeData themeData = Theme.of(context);

    return ChangeNotifierProvider<ProductQueryModel>.value(
      value: _model,
      builder: (BuildContext context, _) {
        context.watch<ProductQueryModel>();

        switch (_model.loadingStatus) {
          // TODO(m123): Don't block the whole screen, just the not loaded part
          case LoadingStatus.ERROR:
            if (!_nextPageFailed && _model.isEmpty()) {
              return _getErrorWidget(
                screenSize,
                themeData,
                _model.loadingError ?? '',
              );
            }
            break;
          case LoadingStatus.LOADING:
            if (_model.isEmpty()) {
              return SearchLoadingScreen(title: widget.name);
            }
            break;
          case LoadingStatus.LOADED:
            if (_model.isEmpty()) {
              // TODO(monsieurtanuki): should be tracked as well, shouldn't it?
              return SearchEmptyScreen(
                name: widget.name,
                includeAppBar: widget.includeAppBar,
                emptiness: _getEmptyText(
                  themeData,
                  appLocalizations.no_product_found_explanation(widget.name),
                ),
              );
            }
            AnalyticsHelper.trackSearch(
              search: widget.name,
              searchCount: _model.displayBarcodes.length,
            );
            break;
        }
        // Now used in two cases.
        // 1. we have data downloaded and we display it (normal mode)
        // 2. we are downloading extra data, and display what we already knew
        return _getNotEmptyScreen(screenSize, themeData, appLocalizations);
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // TODO(monsieurtanuki): put that in a specific Widget class
  Widget _getNotEmptyScreen(
    Size screenSize,
    ThemeData themeData,
    AppLocalizations appLocalizations,
  ) {
    final int itemCount = _getItemCount();

    return SmoothScaffold(
      appBar: widget.includeAppBar
          ? SmoothAppBar(
              elevation: 2,
              automaticallyImplyLeading: false,
              leading: const SmoothBackButton(),
              title: SearchAppBarTitle(
                title: widget.searchResult
                    ? widget.name
                    : appLocalizations.product_search_same_category,
                editableAppBarTitle:
                    widget.searchResult && widget.editableTitle,
                multiLines: !widget.searchResult,
              ),
              subTitle: !widget.searchResult ? Text(widget.name) : null,
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () async => _refreshList(),
        child: ListView.separated(
          controller: _scrollController,
          padding: widget.includeAppBar ? null : EdgeInsetsDirectional.zero,
          // To allow refresh even when not the whole page is filled
          physics: const AlwaysScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            if (index == 0) {
              // on top, a message
              return _getTopMessagesCard();
            }
            index--;

            final int barcodesCount = _model.displayBarcodes.length;

            if (index >= barcodesCount) {
              if (_nextPageFailed) {
                return SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: LARGE_SPACE,
                      end: LARGE_SPACE,
                      top: VERY_LARGE_SPACE,
                      bottom: VERY_LARGE_SPACE + _FOOTER_BOTTOM_FAB_CLEARANCE,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            appLocalizations
                                .product_search_could_not_load_more_results,
                          ),
                        ),
                        const SizedBox(width: SMALL_SPACE),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _nextPageFailed = false;
                            });
                            _downloadNextPage(retry: true);
                          },
                          child: Text(appLocalizations.retry_button_label),
                        ),
                      ],
                    ),
                  ),
                );
              }
              // TODO(monsieurtanuki): maybe call it earlier, like for first unknown page index - 5?
              _downloadNextPage();

              // When scrolling below the last loaded item (index > barcodesCount)
              // We first show a [SmoothProductCardTemplate]
              // and after that a loading indicator + some space below it as the next item.

              // The amount you scrolled over the index
              final int overscrollIndex =
                  index - barcodesCount + 1 - _OVERSCROLL_TEMPLATE_COUNT;

              if (overscrollIndex < _OVERSCROLL_TEMPLATE_COUNT - 2) {
                return SmoothProductCardTemplate(
                  message: appLocalizations.loading_dialog_default_title,
                );
              } else {
                return const SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: VERY_LARGE_SPACE,
                      bottom: VERY_LARGE_SPACE + _FOOTER_BOTTOM_FAB_CLEARANCE,
                    ),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                );
              }
            }
            return ProductListItemSimple(
              barcode: _model.displayBarcodes[index],
            );
          },
          itemCount: itemCount,
          separatorBuilder: (BuildContext context, int index) {
            if (index > 0 && index < itemCount - 1) {
              return const Divider();
            } else {
              return EMPTY_WIDGET;
            }
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Expanded(
            child: RankingFloatingActionButton(
              onPressed: () =>
                  Navigator.of(context, rootNavigator: true).push<Widget>(
                    MaterialPageRoute<Widget>(
                      builder: (BuildContext context) =>
                          PersonalizedRankingPage(
                            barcodes: _model.displayBarcodes,
                            title: widget.name,
                          ),
                    ),
                  ),
            ),
          ),
          Visibility(
            visible: _showBackToTopButton,
            child: AnimatedOpacity(
              duration: SmoothAnimationsDuration.short,
              opacity: _showBackToTopButton ? 1.0 : 0.0,
              child: SmoothRevealAnimation(
                animationCurve: Curves.easeInOutBack,
                startOffset: const Offset(0.0, 1.0),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: SMALL_SPACE),
                  child: SizedBox(
                    height: MINIMUM_TOUCH_SIZE,
                    child: ElevatedButton(
                      onPressed: () {
                        _scrollToTop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: themeData.colorScheme.secondary,
                        foregroundColor: themeData.colorScheme.onSecondary,
                        shape: const CircleBorder(),
                        padding: EdgeInsetsDirectional.zero,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_upward,
                          color: themeData.colorScheme.onSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _getItemCount() {
    //  1 additional widget, on top of ALL expected products
    final int count = _model.displayBarcodes.length + 1;

    if (_nextPageFailed) {
      return count + 1;
    }

    // +x loading tiles
    // +2 further indicator that more products are loading and some space below
    // but only while more are possible
    if (_model.totalSize > _model.displayBarcodes.length) {
      return count + _OVERSCROLL_TEMPLATE_COUNT + 1;
    }
    return count;
  }

  Widget _getErrorWidget(
    Size screenSize,
    ThemeData themeData,
    String errorMessage,
  ) {
    return SearchEmptyScreen(
      name: widget.name,
      includeAppBar: false,
      emptiness: Padding(
        padding: const EdgeInsetsDirectional.all(SMALL_SPACE),
        child: SmoothErrorCard(
          errorMessage: errorMessage,
          tryAgainFunction: retryConnection,
        ),
      ),
    );
  }

  Widget _getEmptyText(ThemeData themeData, String message) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final PagedProductQuery pagedProductQuery = _model.supplier.productQuery;
    final PagedProductQuery? worldQuery = pagedProductQuery.getWorldQuery();

    final SmoothColorsThemeExtension theme = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();

    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      children: <Widget>[
        Expanded(
          child: FractionallySizedBox(
            widthFactor: 0.75,
            child: Column(
              mainAxisAlignment: .center,
              spacing: LARGE_SPACE,
              children: <Widget>[
                Material(
                  color: theme.errorBackground,
                  shape: const CircleBorder(),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 40.0,
                      vertical: 35.0,
                    ),
                    child: Column(
                      spacing: LARGE_SPACE,
                      children: <Widget>[
                        icons.Milk.unhappy(size: 65.0, color: theme.error),
                      ],
                    ),
                  ),
                ),
                TextWithBoldParts(
                  text: message,
                  textAlign: TextAlign.center,
                  textStyle: const TextStyle(fontSize: 15.5),
                ),
              ],
            ),
          ),
        ),
        if (worldQuery != null)
          Material(
            color: lightTheme ? theme.primaryBlack : theme.primaryUltraBlack,
            elevation: 4.0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: MEDIUM_SPACE,
                  vertical: LARGE_SPACE,
                ),
                child: Column(
                  spacing: VERY_LARGE_SPACE,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: .start,
                      spacing: LARGE_SPACE,
                      children: <Widget>[
                        Material(
                          shape: const CircleBorder(),
                          color: theme.secondaryVibrant,
                          child: const Padding(
                            padding: EdgeInsetsDirectional.all(SMALL_SPACE),
                            child: icons.LightBulb(color: Colors.white),
                          ),
                        ),
                        Expanded(
                          child: TextWithBoldParts(
                            text: appLocalizations
                                .no_product_found_try_world_results,
                            textStyle: const TextStyle(
                              fontSize: 15.0,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    FractionallySizedBox(
                      widthFactor: 0.9,
                      child: Material(
                        type: MaterialType.button,
                        color: lightTheme ? theme.primaryBlack : Colors.black26,
                        shape: const RoundedRectangleBorder(
                          borderRadius: ROUNDED_BORDER_RADIUS,
                          side: BorderSide(color: Colors.white54),
                        ),
                        child: InkWell(
                          borderRadius: ROUNDED_BORDER_RADIUS,
                          onTap: () async =>
                              ProductQueryPageHelper.openBestChoice(
                                productQuery: worldQuery,
                                localDatabase: context.read<LocalDatabase>(),
                                name: widget.name,
                                context: context,
                                editableAppBarTitle: widget.includeAppBar,
                                editableTitle: widget.editableTitle,
                              ),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: LARGE_SPACE,
                              vertical: SMALL_SPACE,
                            ),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    appLocalizations.world_results_action,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                icons.CircledArrow.horizontalDirectional(
                                  context,
                                  type: icons.CircledArrowType.thin,
                                  size: 30.0,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _getTopMessagesCard() {
    final PagedProductQuery pagedProductQuery = _model.supplier.productQuery;
    final PagedProductQuery? worldQuery = pagedProductQuery.getWorldQuery();

    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    String counting = appLocalizations.user_list_length(
      _model.totalSize,
    );
    if (pagedProductQuery.hasDifferentCountryWorldData()) {
      if (pagedProductQuery.world) {
        counting += ' (${appLocalizations.world_results_label})';
      } else {
        final String? countryName = _country?.localizedName;
        if (countryName != null) {
          counting += ' ($countryName)';
        }
      }
    }

    final List<String> messages = <String>[];
    final int? lastUpdate = _model.supplier.timestamp;
    if (lastUpdate != null) {
      final String lastTime =
          ProductQueryPageHelper.getDurationStringFromTimestamp(
            lastUpdate,
            context,
          );
      messages.add('${appLocalizations.cached_results_from}\n$lastTime');
    }

    return QueryResultsBanner(
      mainText: counting,
      extraLines: messages,
      trailing: pagedProductQuery.getWorldQuery() != null
          ? _getIconButton(
              _getWorldAction(
                appLocalizations,
                worldQuery!,
                widget.includeAppBar,
              ),
            )
          : null,
    );
  }

  Widget _getIconButton(_Action action) => IconButton(
    tooltip: action.text,
    icon: Icon(action.iconData),
    onPressed: action.onPressed,
  );

  _Action _getWorldAction(
    AppLocalizations appLocalizations,
    PagedProductQuery worldQuery,
    bool editableAppBarTitle,
  ) => _Action(
    text: appLocalizations.world_results_action,
    iconData: const icons.World.help().icon,
    onPressed: () async => ProductQueryPageHelper.openBestChoice(
      productQuery: worldQuery,
      localDatabase: context.read<LocalDatabase>(),
      name: widget.name,
      context: context,
      editableAppBarTitle: editableAppBarTitle,
      editableTitle: widget.editableTitle,
    ),
  );

  void retryConnection() {
    if (mounted) {
      setState(() {
        _model = _getModel(widget.productListSupplier);
        _nextPageFailed = false;
        _loadingNext = false;
      });
    }
  }

  ProductQueryModel _getModel(ProductListSupplier supplier) =>
      ProductQueryModel(supplier);

  Future<void> _refreshList() async {
    final ProductQueryModel model = _model;
    bool successfullyLoaded = false;
    try {
      successfullyLoaded = await model.loadFromTop();
      if (!successfullyLoaded && mounted && identical(model, _model)) {
        await LoadingDialog.error(context: context, title: model.loadingError);
      }
    } catch (e) {
      if (mounted && identical(model, _model)) {
        await LoadingDialog.error(context: context, title: model.loadingError);
      }
    } finally {
      if (identical(model, _model)) {
        if (successfullyLoaded) {
          _nextPageFailed = false;
          _scrollToTop(instant: true);
        }
        if (mounted) {
          setState(() {});
        }
      }
    }
  }

  void _scrollToTop({bool instant = false}) {
    if (instant) {
      _scrollController.jumpTo(0);
    } else {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 6),
        curve: Curves.linear,
      );
    }
  }

  /// Flags if the next page is currently being downloaded.
  bool _loadingNext = false;

  /// Downloads the next page, asynchronously.
  Future<void> _downloadNextPage({bool retry = false}) async {
    if (_loadingNext) {
      return;
    }
    final ProductQueryModel model = _model;
    _loadingNext = true;
    try {
      final bool result = await model.loadNextPage(advancePage: !retry);
      if (mounted && identical(model, _model)) {
        setState(() {
          _nextPageFailed = !result;
        });
      }
    } catch (e) {
      if (mounted && identical(model, _model)) {
        setState(() {
          _nextPageFailed = true;
        });
      }
    } finally {
      if (mounted && identical(model, _model)) {
        _loadingNext = false;
      }
    }
  }
}

// TODO(monsieurtanki): put it in a specific reusable class
class _Action {
  _Action({
    required this.iconData,
    required this.text,
    required this.onPressed,
  });

  final IconData iconData;
  final String text;
  final VoidCallback onPressed;
}
